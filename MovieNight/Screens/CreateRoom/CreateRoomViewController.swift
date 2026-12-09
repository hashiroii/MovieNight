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

    @IBOutlet private weak var nameTextField: UITextField!
    @IBOutlet private weak var movieLabel: UILabel!
    @IBOutlet private weak var datePicker: UIDatePicker!
    @IBOutlet private weak var guestsTextField: UITextField!
    @IBOutlet private weak var doneButton: UIBarButtonItem!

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
        movieLabel.text = "Movie: \(movieTitle ?? "choose later")"
        datePicker.minimumDate = Date()
        updateDoneButton()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        nameTextField.becomeFirstResponder()
    }

    // MARK: - Actions

    @IBAction private func cancelTapped(_ sender: UIBarButtonItem) {
        delegate?.createRoomViewControllerDidCancel(self)
    }

    @IBAction private func doneTapped(_ sender: UIBarButtonItem) {
        guard !roomName.isEmpty else { return }
        let room = Room(id: UUID(), name: roomName, movieTitle: movieTitle,
                        date: datePicker.date, guests: guests)
        delegate?.createRoomViewController(self, didCreate: room)
    }

    @IBAction private func nameChanged(_ sender: UITextField) {
        updateDoneButton()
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

    private func updateDoneButton() {
        doneButton.isEnabled = !roomName.isEmpty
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
