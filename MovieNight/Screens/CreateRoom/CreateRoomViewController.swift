import UIKit

protocol RoomCreationDelegate: AnyObject {
    func createRoomViewController(_ controller: CreateRoomViewController, didCreate room: Room)
    func createRoomViewControllerDidCancel(_ controller: CreateRoomViewController)
}

extension RoomCreationDelegate where Self: UIViewController {
    /// Cancel only closes the modal, so every screen that presents it does the same.
    func createRoomViewControllerDidCancel(_ controller: CreateRoomViewController) {
        dismiss(animated: true)
    }
}

final class CreateRoomViewController: UIViewController {

    @IBOutlet private weak var headingLabel: UILabel!
    @IBOutlet private weak var nameTextField: UITextField!
    @IBOutlet private weak var movieLabel: UILabel!
    @IBOutlet private weak var datePicker: UIDatePicker!
    @IBOutlet private weak var guestsTextField: UITextField!
    @IBOutlet private weak var createBarButton: UIBarButtonItem!
    @IBOutlet private weak var createButton: UIButton!

    private let movieTitle: String?
    private weak var delegate: RoomCreationDelegate?

    init?(coder: NSCoder, movieTitle: String?, delegate: RoomCreationDelegate) {
        self.movieTitle = movieTitle
        self.delegate = delegate
        super.init(coder: coder)
    }

    required init?(coder: NSCoder) {
        fatalError("Use init(coder:movieTitle:delegate:) to create CreateRoomViewController")
    }

    /// The modal lives in its own navigation controller so it gets the Cancel and Done buttons.
    static func makeModal(movieTitle: String?, delegate: RoomCreationDelegate) -> UINavigationController {
        let storyboard = UIStoryboard(name: "CreateRoom", bundle: nil)
        let createRoomVC = storyboard.instantiateViewController(identifier: "CreateRoomViewController") { coder in
            CreateRoomViewController(coder: coder, movieTitle: movieTitle, delegate: delegate)
        }
        return UINavigationController(rootViewController: createRoomVC)
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        nameTextField.delegate = self
        guestsTextField.delegate = self
        headingLabel.setTitle("Create", bold: "Room")
        movieLabel.text = movieTitle ?? "Choose later"
        datePicker.minimumDate = Date()
        updateCreateButtons()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        nameTextField.becomeFirstResponder()
    }

    // MARK: - Actions

    @IBAction private func cancelTapped(_ sender: UIBarButtonItem) {
        delegate?.createRoomViewControllerDidCancel(self)
    }

    /// Both the Create button in the bar and the big button at the bottom call this.
    @IBAction private func createTapped(_ sender: Any) {
        guard !roomName.isEmpty else { return }
        let room = Room(id: UUID(), name: roomName, movieTitle: movieTitle,
                        date: datePicker.date, guests: guests)
        delegate?.createRoomViewController(self, didCreate: room)
    }

    @IBAction private func nameChanged(_ sender: UITextField) {
        updateCreateButtons()
    }

    // MARK: - Helpers

    private var roomName: String {
        (nameTextField.text ?? "").trimmingCharacters(in: .whitespaces)
    }

    /// "Magzhan, Aigerim" becomes ["Magzhan", "Aigerim"].
    private var guests: [String] {
        (guestsTextField.text ?? "")
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
    }

    private func updateCreateButtons() {
        createBarButton.isEnabled = !roomName.isEmpty
        createButton.isEnabled = !roomName.isEmpty
    }
}

// MARK: - UITextFieldDelegate

extension CreateRoomViewController: UITextFieldDelegate {

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == nameTextField {
            guestsTextField.becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
        }
        return true
    }
}
