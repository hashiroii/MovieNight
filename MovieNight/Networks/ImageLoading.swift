import UIKit

@MainActor
protocol ImageLoading {
    func load(_ url: URL?, into imageView: UIImageView)
    func cancelLoad(on imageView: UIImageView)
}
