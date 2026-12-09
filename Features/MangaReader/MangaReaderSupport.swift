import Foundation
import UIKit

struct MangaPage: Identifiable, Hashable {
    let id: Int
    let urls: [URL]
    let width: CGFloat
    let height: CGFloat

    var url: URL { urls[0] }
    var ratio: CGFloat { width > 0 && height > 0 ? height / width : 0 }
    var maxPixel: CGFloat { min(4096, max(1300, 1300 * (ratio > 0 ? ratio : 1.5))) }
}
