import UIKit

/// A borderless text field with space on the sides, like the inputs in our Figma.
final class PaddedTextField: UITextField {

    private let padding = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 12)

    override func textRect(forBounds bounds: CGRect) -> CGRect {
        bounds.inset(by: padding)
    }

    override func editingRect(forBounds bounds: CGRect) -> CGRect {
        bounds.inset(by: padding)
    }

    override func placeholderRect(forBounds bounds: CGRect) -> CGRect {
        bounds.inset(by: padding)
    }
}
