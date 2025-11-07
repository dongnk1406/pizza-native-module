import NitroModules
import UIKit

@objcMembers
class HybridCameraNitroView: HybridCameraNitroViewSpec {
    var view: UIView

    private let datePicker: UIDatePicker = {
        let picker = UIDatePicker()
        picker.datePickerMode = .date
        picker.preferredDatePickerStyle = .inline
        picker.translatesAutoresizingMaskIntoConstraints = false
        return picker
    }()

    override init() {
        let container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(datePicker)

        NSLayoutConstraint.activate([
            datePicker.topAnchor.constraint(equalTo: container.topAnchor),
            datePicker.leadingAnchor.constraint(
                equalTo: container.leadingAnchor),
            datePicker.trailingAnchor.constraint(
                equalTo: container.trailingAnchor),
            datePicker.bottomAnchor.constraint(equalTo: container.bottomAnchor),
        ])

        self.view = container

        super.init()

        datePicker.addTarget(
            self, action: #selector(dateChanged(_:)), for: .valueChanged)
    }

    // Handle date selection
    @objc func dateChanged(_ sender: UIDatePicker) {
        let selectedDate = sender.date
        print("Selected date: \(selectedDate)")
        // You can send this date to JS or trigger other logic here
    }
}
