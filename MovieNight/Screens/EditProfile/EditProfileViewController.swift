import UIKit

protocol EditProfileDelegate: AnyObject {
    func editProfileViewController(_ controller: EditProfileViewController, didSave profile: Profile)
    func editProfileViewControllerDidCancel(_ controller: EditProfileViewController)
}

final class EditProfileViewController: UIViewController {

    @IBOutlet private weak var nameTextField: UITextField!
    @IBOutlet private weak var usernameTextField: UITextField!
    @IBOutlet private weak var bioTextField: UITextField!
    @IBOutlet private weak var saveBarButton: UIBarButtonItem!

    private let profile: Profile
    private weak var delegate: EditProfileDelegate?

    // MARK: - Lifecycle

    init?(coder: NSCoder, profile: Profile, delegate: EditProfileDelegate) {
        self.profile = profile
        self.delegate = delegate
        super.init(coder: coder)
    }

    required init?(coder: NSCoder) {
        fatalError("Use init(coder:profile:delegate:) to create EditProfileViewController")
    }

    static func makeModal(profile: Profile, delegate: EditProfileDelegate) -> UINavigationController {
        let storyboard = UIStoryboard(name: "EditProfile", bundle: nil)
        let editVC = storyboard.instantiateViewController(identifier: "EditProfileViewController") { coder in
            EditProfileViewController(coder: coder, profile: profile, delegate: delegate)
        }
        return UINavigationController(rootViewController: editVC)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        nameTextField.text = profile.name
        usernameTextField.text = profile.username
        bioTextField.text = profile.bio
        nameTextField.delegate = self
        usernameTextField.delegate = self
        bioTextField.delegate = self
        updateSaveButton()
    }

    // MARK: - Actions

    @IBAction private func cancelTapped(_ sender: UIBarButtonItem) {
        delegate?.editProfileViewControllerDidCancel(self)
    }

    @IBAction private func saveTapped(_ sender: UIBarButtonItem) {
        let updated = Profile(name: trimmed(nameTextField),
                              username: trimmed(usernameTextField),
                              bio: trimmed(bioTextField))
        delegate?.editProfileViewController(self, didSave: updated)
    }

    @IBAction private func textChanged(_ sender: UITextField) {
        updateSaveButton()
    }

    // MARK: - Helpers

    private func trimmed(_ textField: UITextField) -> String {
        (textField.text ?? "").trimmingCharacters(in: .whitespaces)
    }

    private func updateSaveButton() {
        saveBarButton.isEnabled = !trimmed(nameTextField).isEmpty && !trimmed(usernameTextField).isEmpty
    }
}

// MARK: - UITextFieldDelegate
extension EditProfileViewController: UITextFieldDelegate {

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
