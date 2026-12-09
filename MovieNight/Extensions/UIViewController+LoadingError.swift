import UIKit

extension UIViewController {

    func showLoadingError(_ error: Error, retry: @escaping () -> Void) {
        let alert = UIAlertController(title: "Couldn't load movies",
                                      message: error.localizedDescription,
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Retry", style: .default) { _ in retry() })
        present(alert, animated: true)
    }
}
