import UIKit

final class RoomCell: UITableViewCell {

    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var detailLabel: UILabel!

    func configure(with room: Room) {
        titleLabel.text = room.name
        detailLabel.text = room.detailText
    }
}
