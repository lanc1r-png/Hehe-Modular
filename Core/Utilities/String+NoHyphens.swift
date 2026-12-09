import Foundation

extension String {
    var noHyphens: String { replacingOccurrences(of: "-", with: " ") }
}
