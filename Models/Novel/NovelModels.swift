import Foundation

struct NovelChapter: Identifiable, Hashable {
    let id: Int
    let volume: String
    let number: String
    let name: String
    let date: Date?
}
