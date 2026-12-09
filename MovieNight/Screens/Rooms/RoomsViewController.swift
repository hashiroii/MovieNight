import UIKit

final class RoomsViewController: UIViewController {

    @IBOutlet private weak var segmentedControl: UISegmentedControl!
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var messageLabel: UILabel!

    private enum Tab: Int {
        case rooms
        case invitations
    }

    private let roomStore: RoomStoring = UserDefaultsRoomStore()
    private var rooms: [Room] = []
    private var invitations: [Invitation] = []

    private var selectedTab: Tab {
        Tab(rawValue: segmentedControl.selectedSegmentIndex) ?? .rooms
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // A room may have been added from the movie screen while this tab was hidden.
        reloadFromStore()
    }

    // MARK: - Actions

    @IBAction private func sectionChanged(_ sender: UISegmentedControl) {
        render()
    }

    @IBAction private func addTapped(_ sender: UIBarButtonItem) {
        let modal = CreateRoomViewController.makeModal(movieTitle: nil, delegate: self)
        present(modal, animated: true)
    }

    // MARK: - Data

    private func reloadFromStore() {
        rooms = roomStore.loadRooms().sorted { $0.date < $1.date }
        invitations = roomStore.loadInvitations()
        render()
    }

    private func accept(_ invitation: Invitation) {
        invitations.removeAll { $0.id == invitation.id }
        roomStore.saveInvitations(invitations)
        roomStore.add(invitation.makeRoom())
        reloadFromStore()
    }

    private func decline(_ invitation: Invitation) {
        invitations.removeAll { $0.id == invitation.id }
        roomStore.saveInvitations(invitations)
        render()
    }

    private func deleteRoom(at index: Int) {
        rooms.remove(at: index)
        roomStore.saveRooms(rooms)
        render()
    }

    // MARK: - UI

    private func render() {
        let count = invitations.count
        segmentedControl.setTitle(count == 0 ? "Invitations" : "Invitations (\(count))",
                                  forSegmentAt: Tab.invitations.rawValue)
        navigationController?.tabBarItem.badgeValue = count == 0 ? nil : "\(count)"

        switch selectedTab {
        case .rooms:
            messageLabel.text = "No rooms yet. Tap + or add one from a movie."
            messageLabel.isHidden = !rooms.isEmpty
        case .invitations:
            messageLabel.text = "No invitations right now"
            messageLabel.isHidden = !invitations.isEmpty
        }
        tableView.reloadData()
    }
}

// MARK: - UITableViewDataSource

extension RoomsViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch selectedTab {
        case .rooms: return rooms.count
        case .invitations: return invitations.count
        }
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch selectedTab {
        case .rooms:
            let cell = tableView.dequeueReusableCell(withIdentifier: "RoomCell", for: indexPath)
            let room = rooms[indexPath.row]
            var content = cell.defaultContentConfiguration()
            content.text = room.name
            content.secondaryText = room.detailText
            content.secondaryTextProperties.color = .secondaryLabel
            content.image = UIImage(systemName: "popcorn")
            cell.contentConfiguration = content
            return cell
        case .invitations:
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
}

// MARK: - UITableViewDelegate

extension RoomsViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        guard selectedTab == .rooms else { return nil }
        let delete = UIContextualAction(style: .destructive, title: "Delete") { [weak self] _, _, completion in
            self?.deleteRoom(at: indexPath.row)
            completion(true)
        }
        return UISwipeActionsConfiguration(actions: [delete])
    }
}

// MARK: - RoomCreationDelegate

extension RoomsViewController: RoomCreationDelegate {

    func createRoomViewController(_ controller: CreateRoomViewController, didCreate room: Room) {
        roomStore.add(room)
        segmentedControl.selectedSegmentIndex = Tab.rooms.rawValue
        reloadFromStore()
        dismiss(animated: true)
    }

    func createRoomViewControllerDidCancel(_ controller: CreateRoomViewController) {
        dismiss(animated: true)
    }
}
