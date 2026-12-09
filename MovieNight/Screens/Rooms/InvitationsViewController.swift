import UIKit

final class InvitationsViewController: UIViewController {

    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var messageLabel: UILabel!

    private let roomStore: RoomStoring = UserDefaultsRoomStore()
    private var invitations: [Invitation] = []

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        invitations = roomStore.loadInvitations()
        render()
    }

    // MARK: - Data

    private func accept(_ invitation: Invitation) {
        removeInvitation(invitation)
        roomStore.add(invitation.makeRoom())
        render()
    }

    private func decline(_ invitation: Invitation) {
        removeInvitation(invitation)
        render()
    }

    private func removeInvitation(_ invitation: Invitation) {
        invitations.removeAll { $0.id == invitation.id }
        roomStore.saveInvitations(invitations)
    }

    // MARK: - UI

    private func render() {
        messageLabel.isHidden = !invitations.isEmpty
        showInvitationsBadge(invitations.count)
        tableView.reloadData()
    }
}

// MARK: - UITableViewDataSource

extension InvitationsViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        invitations.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "InvitationCell",
                                                       for: indexPath) as? InvitationCell else {
            return UITableViewCell()
        }
        let invitation = invitations[indexPath.row]
        cell.configure(with: invitation,
                       onAccept: { [weak self] in self?.accept(invitation) },
                       onDecline: { [weak self] in self?.decline(invitation) })
        return cell
    }
}
