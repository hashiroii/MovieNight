import UIKit

final class InvitationCell: UITableViewCell {

    @IBOutlet private weak var avatarLabel: UILabel!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var detailLabel: UILabel!

    private var onAccept: (() -> Void)?
    private var onDecline: (() -> Void)?

    override func prepareForReuse() {
        super.prepareForReuse()
        onAccept = nil
        onDecline = nil
    }

    func configure(with invitation: Invitation,
                   onAccept: @escaping () -> Void,
                   onDecline: @escaping () -> Void) {
        // "@magzhan" shows "M", not "@".
        avatarLabel.text = invitation.host.drop { $0 == "@" }.prefix(1).uppercased()
        titleLabel.text = invitation.roomName
        detailLabel.text = invitation.detailText
        self.onAccept = onAccept
        self.onDecline = onDecline
    }

    // MARK: - Actions

    @IBAction private func acceptTapped(_ sender: UIButton) {
        onAccept?()
    }

    @IBAction private func declineTapped(_ sender: UIButton) {
        onDecline?()
    }
}
