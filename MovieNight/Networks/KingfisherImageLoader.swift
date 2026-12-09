import UIKit
import Kingfisher

struct KingfisherImageLoader: ImageLoading {
    func load(_ url: URL?, into imageView: UIImageView) {
        imageView.kf.setImage(with: url, placeholder: UIImage(systemName: "film"))
    }

    func cancelLoad(on imageView: UIImageView) {
        imageView.kf.cancelDownloadTask()
    }
}
