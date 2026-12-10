import UIKit

final class RoomDetailViewController: UIViewController {

    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var dateLabel: UILabel!
    @IBOutlet private weak var movieLabel: UILabel!
    @IBOutlet private weak var chooseMovieButton: UIButton!
    @IBOutlet private weak var guestsLabel: UILabel!

    private var room: Room
    private let roomStore: RoomStoring = UserDefaultsRoomStore()

    init?(coder: NSCoder, room: Room) {
        self.room = room
        super.init(coder: coder)
    }

    required init?(coder: NSCoder) {
        fatalError("Use init(coder:room:) to create RoomDetailViewController")
    }

    static func make(room: Room) -> RoomDetailViewController {
        let storyboard = UIStoryboard(name: "Rooms", bundle: nil)
        return storyboard.instantiateViewController(identifier: "RoomDetailViewController") { coder in
            RoomDetailViewController(coder: coder, room: room)
        }
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        render()
    }

    // MARK: - Actions

    @IBAction private func chooseMovieTapped(_ sender: UIButton) {
        // Magzhan's search screen, but tapping a movie gives it back to this room.
        let picker = SearchViewController.makePicker { [weak self] movie in
            self?.choose(movie)
        }
        navigationController?.pushViewController(picker, animated: true)
    }

    @IBAction private func addGuestTapped(_ sender: UIButton) {
        let alert = UIAlertController(title: "Add Guest",
                                      message: "Type their @username",
                                      preferredStyle: .alert)
        alert.addTextField { textField in
            textField.placeholder = "@username"
            textField.autocapitalizationType = .none
            textField.autocorrectionType = .no
            textField.keyboardType = .twitter
        }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Add", style: .default) { [weak self, weak alert] _ in
            self?.addGuest(alert?.textFields?.first?.text ?? "")
        })
        present(alert, animated: true)
    }

    @IBAction private func deleteTapped(_ sender: UIButton) {
        let alert = UIAlertController(title: "Delete \"\(room.name)\"?",
                                      message: "The room will be removed from this iPhone.",
                                      preferredStyle: .actionSheet)
        alert.addAction(UIAlertAction(title: "Delete Room", style: .destructive) { [weak self] _ in
            self?.deleteRoom()
        })
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }

    // MARK: - Data

    private func choose(_ movie: Movie) {
        room = room.withMovie(movie.title)
        roomStore.update(room)
        render()
        navigationController?.popToViewController(self, animated: true)
    }

    private func addGuest(_ text: String) {
        guard let username = Username(text) else {
            showMessage(title: "Can't add \"\(text.trimmed)\"", message: Username.rule)
            return
        }
        guard !room.hasGuest(username) else {
            showMessage(title: "\(username.handle) is already in this room", message: nil)
            return
        }
        room = room.withGuest(username)
        roomStore.update(room)
        render()
    }

    private func deleteRoom() {
        roomStore.delete(room)
        navigationController?.popViewController(animated: true)
    }

    // MARK: - UI

    private func render() {
        nameLabel.text = room.name
        dateLabel.text = room.dateText
        movieLabel.text = room.movieText
        chooseMovieButton.configuration?.title = room.movieTitle == nil ? "Choose a Movie" : "Change Movie"
        guestsLabel.text = room.guestsText
    }
}
