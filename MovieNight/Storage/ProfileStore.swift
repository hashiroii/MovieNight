import Foundation

protocol ProfileStoring {
    func loadProfile() -> Profile
    func save(_ profile: Profile)
}

struct UserDefaultsProfileStore: ProfileStoring {
    private let defaults: UserDefaults
    private let key = "profile"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    func loadProfile() -> Profile {
        guard let data = defaults.data(forKey: key),
              let profile = try? JSONDecoder().decode(Profile.self, from: data) else {
            return .placeholder
        }
        return profile
    }

    func save(_ profile: Profile) {
        guard let data = try? JSONEncoder().encode(profile) else { return }
        defaults.set(data, forKey: key)
    }
}
