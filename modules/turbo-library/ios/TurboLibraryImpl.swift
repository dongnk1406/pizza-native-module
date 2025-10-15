import Foundation
import PhotosUI
import UniformTypeIdentifiers

@objc public class TurboLibraryImpl: NSObject {
    var onImagePickedSuccess: ((String) -> Void)?
    var onImagePickedError: ((String) -> Void)?

    enum ImagePickerResult {
        case success(String)
        case error(String)
    }

    var rootVC: UIViewController? {
        UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap(\.windows)
            .first(where: \.isKeyWindow)?.rootViewController
    }

    @objc public func getPermissionStatus() -> String {
        let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        return parseStatus(status)
    }

    @objc public func requestPermission(
        onStatusChange: @escaping (String) -> Void
    ) {
        PHPhotoLibrary.requestAuthorization(for: .readWrite) {
            [weak self] status in
            guard let self else { return }
            onStatusChange(self.parseStatus(status))
        }
    }

    @objc public func pickImage(
        onSuccess: @escaping (String) -> Void,
        onError: @escaping (String) -> Void
    ) {
        guard self.onImagePickedSuccess == nil, self.onImagePickedError == nil
        else {
            onError("Already picking image")
            return
        }

        self.onImagePickedSuccess = onSuccess
        self.onImagePickedError = onError

        guard let rootVC else {
            onImagePicked(result: .error("Failed to pick image"))
            return
        }

        var config = PHPickerConfiguration(photoLibrary: .shared())
        config.selectionLimit = 1
        config.filter = .images

        DispatchQueue.main.async {
            let picker = PHPickerViewController(configuration: config)
            picker.delegate = self
            rootVC.present(picker, animated: true)
        }
    }

    private func parseStatus(_ status: PHAuthorizationStatus) -> String {
        switch status {
        case .limited, .authorized:
            return "Authorized"
        case .denied, .restricted:
            return "Unauthorized"
        case .notDetermined:
            return "Not determined"
        @unknown default:
            return "Unknown status"
        }
    }

    private func onImagePicked(result: ImagePickerResult) {
        guard let onImagePickedSuccess, let onImagePickedError else { return }

        DispatchQueue.main.async {
            switch result {
            case .success(let image):
                onImagePickedSuccess(image)
            case .error(let error):
                onImagePickedError(error)
            }

            self.onImagePickedSuccess = nil
            self.onImagePickedError = nil
        }
    }
}

extension TurboLibraryImpl: PHPickerViewControllerDelegate {
    public func picker(
        _ picker: PHPickerViewController,
        didFinishPicking results: [PHPickerResult]
    ) {
        picker.dismiss(animated: true)

        // Handle case when user cancels without selecting anything
        guard !results.isEmpty else {
            onImagePicked(result: .error("No image selected"))
            return
        }

        guard let itemProvider = results.first?.itemProvider,
            itemProvider.hasItemConformingToTypeIdentifier(
                UTType.image.identifier)
        else {
            onImagePicked(result: .error("Selected item is not an image"))
            return
        }

        itemProvider.loadObject(ofClass: UIImage.self) { [weak self] object, error in
            guard let self else { return }
            
            guard let image = object as? UIImage, error == nil else {
                DispatchQueue.main.async {
                    self.onImagePicked(
                        result: .error(
                            error?.localizedDescription ?? "Failed to load image"))
                }
                return
            }
            
            // Convert image to JPEG data
            guard let imageData = image.jpegData(compressionQuality: 0.8) else {
                DispatchQueue.main.async {
                    self.onImagePicked(result: .error("Failed to convert image to JPEG"))
                }
                return
            }
            
            // Convert to base64 string
            let base64String = imageData.base64EncodedString()
            let dataURL = "data:image/jpeg;base64,\(base64String)"
            
            DispatchQueue.main.async {
                self.onImagePicked(result: .success(dataURL))
            }
        }
    }
}
