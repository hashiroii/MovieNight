import UIKit

final class RoomsViewController: UIViewController {

    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var bannerTitleLabel: UILabel!
    @IBOutlet private weak var activeCountLabel: UILabel!
    @IBOutlet private weak var invitationsButton: UIBarButtonItem!

    private let roomStore: RoomStoring = UserDefaultsRoomStore()
    private var rooms: [Room] = []

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        bannerTitleLabel.setTitle("Group", bold: "Watch")
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Rooms may change on the movie screen or after accepting an invitation.
        reloadFromStore()
    }

    // MARK: - Actions

    @IBAction private func createRoomTapped(_ sender: UIButton) {
        let modal = CreateRoomViewController.makeModal(movieTitle: nil, delegate: self)
        present(modal, animated: true)
    }

    // MARK: - Data

    private func reloadFromStore() {
        rooms = roomStore.loadRooms().sorted { $0.date < $1.date }
        let invitationCount = roomStore.loadInvitations().count

        activeCountLabel.text = "\(rooms.count) active"
        invitationsButton.image = UIImage(systemName: invitationCount == 0 ? "envelope" : "envelope.badge")
        showInvitationsBadge(invitationCount)
        tableView.reloadData()
    }

    private func deleteRoom(at index: Int) {
        roomStore.delete(rooms[index])
        reloadFromStore()
    }
}

// MARK: - UITableViewDataSource

extension RoomsViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // With no rooms we still show one row that explains what to do.
        rooms.isEmpty ? 1 : rooms.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard !rooms.isEmpty else {
            return tableView.dequeueReusableCell(withIdentifier: "EmptyRoomsCell", for: indexPath)
        }
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "RoomCell",
                                                       for: indexPath) as? RoomCell else {
            return UITableViewCell()
        }
        cell.configure(with: rooms[indexPath.row])
        return cell
    }
}

// MARK: - UITableViewDelegate

extension RoomsViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard !rooms.isEmpty else { return }
        let detailVC = RoomDetailViewController.make(room: rooms[indexPath.row])
        navigationController?.pushViewController(detailVC, animated: true)
    }

    func tableView(_ tableView: UITableView,
                   trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        guard !rooms.isEmpty else { return nil }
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
        reloadFromStore()
        dismiss(animated: true)
    }
}
