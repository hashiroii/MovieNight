import UIKit

extension UIViewController {

    /// A simple alert with one OK button. Room Details and Create Room both use it for wrong usernames.
    func showMessage(title: String, message: String?) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
