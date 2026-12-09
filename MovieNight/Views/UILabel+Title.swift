import UIKit

extension UILabel {
    /// Headers in our Figma have a regular word and a bold word: "Group **Watch**", "Create **Room**".
    func setTitle(_ regular: String, bold: String) {
        let size = font.pointSize
        let title = NSMutableAttributedString(
            string: regular + " ",
            attributes: [.font: UIFont.systemFont(ofSize: size, weight: .regular)]
        )
        title.append(NSAttributedString(
            string: bold,
            attributes: [.font: UIFont.systemFont(ofSize: size, weight: .bold)]
        ))
        attributedText = title
    }
}
