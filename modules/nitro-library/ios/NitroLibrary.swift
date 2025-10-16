import NitroModules
import PhotosUI

class NitroLibrary: HybridNitroLibrarySpec {
    var rootVC: UIViewController? {
        UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap(\.windows)
            .first(where: \.isKeyWindow)?.rootViewController
    }

    private var pickerPromise: NitroModules.Promise<[String]?>?

    func getPermissionStatus() throws -> String {
        let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        return parseStatus(status)
    }

    func requestPermission() throws -> NitroModules.Promise<String> {
        let promise = NitroModules.Promise<String>()

        PHPhotoLibrary.requestAuthorization(for: .readWrite) { status in
            let result = self.parseStatus(status)
            promise.resolve(withResult: result)
        }

        return promise
    }

    public func multiply(a: Double, b: Double) throws -> Double {
        return a * b
    }

    func pickImage(props: PickImageProps) throws
        -> NitroModules.Promise<[String]?>
    {
        let promise = NitroModules.Promise<[String]?>()
        pickerPromise = promise

        DispatchQueue.main.async {
            var config = PHPickerConfiguration()
            config.selectionLimit = Int(props.limit)
            config.filter = .images

            let picker = PHPickerViewController(configuration: config)
            picker.delegate = self

            if self.rootVC != nil {
                self.rootVC?.present(picker, animated: true)
            } else {
                let error = NSError(
                    domain: "ImagePicker", code: 1,
                    userInfo: [
                        NSLocalizedDescriptionKey:
                            "Unable to find root view controller"
                    ])
                promise.reject(withError: error)
            }
        }

        return promise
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
}

extension NitroLibrary: PHPickerViewControllerDelegate {
    func picker(
        _ picker: PHPickerViewController,
        didFinishPicking results: [PHPickerResult]
    ) {
        picker.dismiss(animated: true)

        guard !results.isEmpty, let promise = pickerPromise else {
            pickerPromise?.resolve(withResult: nil)
            pickerPromise = nil
            return
        }

        var imagePaths: [String] = []
        let group = DispatchGroup()

        for result in results {
            let provider = result.itemProvider
            if provider.canLoadObject(ofClass: UIImage.self) {
                group.enter()
                provider.loadObject(ofClass: UIImage.self) { image, error in
                    defer { group.leave() }

                    guard let uiImage = image as? UIImage,
                        let data = uiImage.jpegData(compressionQuality: 0.8)
                    else { return }

                    let tempDir = NSTemporaryDirectory()
                    let fileName = UUID().uuidString + ".jpg"
                    let filePath = (tempDir as NSString).appendingPathComponent(
                        fileName)

                    do {
                        try data.write(to: URL(fileURLWithPath: filePath))
                        imagePaths.append(filePath)
                    } catch {
                        print("Failed to save image: \(error.localizedDescription)")
                    }
                }
            }
        }

        group.notify(queue: .main) {
            promise.resolve(withResult: imagePaths)
        }
    }
}
