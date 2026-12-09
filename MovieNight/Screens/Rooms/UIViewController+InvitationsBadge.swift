import UIKit

extension UIViewController {
    /// The Rooms tab shows how many invitations are waiting. Both Rooms screens update it.
    func showInvitationsBadge(_ count: Int) {
        navigationController?.tabBarItem.badgeValue = count == 0 ? nil : "\(count)"
    }
}
