import Foundation

protocol RoomStoring {
    func loadRooms() -> [Room]
    func saveRooms(_ rooms: [Room])
    func loadInvitations() -> [Invitation]
    func saveInvitations(_ invitations: [Invitation])
}

extension RoomStoring {
    func add(_ room: Room) {
        saveRooms(loadRooms() + [room])
    }

    func update(_ room: Room) {
        saveRooms(loadRooms().map { $0.id == room.id ? room : $0 })
    }

    func delete(_ room: Room) {
        saveRooms(loadRooms().filter { $0.id != room.id })
    }
}

/// Keeps rooms and invitations on the device as JSON inside UserDefaults.
struct UserDefaultsRoomStore: RoomStoring {
    private let defaults: UserDefaults
    private let roomsKey = "rooms"
    private let invitationsKey = "invitations"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    func loadRooms() -> [Room] {
        load([Room].self, forKey: roomsKey) ?? []
    }

    func saveRooms(_ rooms: [Room]) {
        save(rooms, forKey: roomsKey)
    }

    func loadInvitations() -> [Invitation] {
        if let invitations = load([Invitation].self, forKey: invitationsKey) {
            return invitations
        }
        // First launch: save the samples so their ids stay the same between launches.
        let samples = Invitation.samples()
        saveInvitations(samples)
        return samples
    }

    func saveInvitations(_ invitations: [Invitation]) {
        save(invitations, forKey: invitationsKey)
    }

    // MARK: - JSON

    private func load<T: Decodable>(_ type: T.Type, forKey key: String) -> T? {
        guard let data = defaults.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(type, from: data)
    }

    private func save<T: Encodable>(_ value: T, forKey key: String) {
        guard let data = try? JSONEncoder().encode(value) else { return }
        defaults.set(data, forKey: key)
    }
}
