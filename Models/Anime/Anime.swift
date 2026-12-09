import Foundation

struct Anime: Codable, Identifiable, Hashable {
    private enum RatingKeys: String, CodingKey { case rating, rate }

    let id: Int
    let name: String?
    let rusName: String?
    let engName: String?
    let slugUrl: String?
    let cover: Cover?
    let summary: String?
    let genres: [NamedItem]?
    let tags: [NamedItem]?
    let authors: [NamedItem]?
    let otherNames: [String]?
    let episodesCount: Int?
    let rateAvg: String?
    let rateVotes: Int?
    let status: NamedItem?
    let type: NamedItem?
    let ageRestriction: NamedItem?
    let releaseDateString: String?

    var displayTitle: String {
        if let r = rusName, !r.isEmpty { return r }
        return name ?? engName ?? "Без названия"
    }
    var cardTitle: String { displayTitle.noHyphens }
    var imageURL: URL? {
        let s = LibSite.current.isBook
            ? (cover?.md ?? cover?.default ?? cover?.thumbnail)
            : (cover?.thumbnail ?? cover?.md ?? cover?.default)
        return s.flatMap(URL.init(string:))
    }
    var posterURL: URL? {
        (cover?.md ?? cover?.default ?? cover?.thumbnail).flatMap(URL.init(string:))
    }
    var largeImageURL: URL? {
        (cover?.default ?? cover?.md ?? cover?.thumbnail).flatMap(URL.init(string:))
    }

    enum CodingKeys: String, CodingKey {
        case id, name, summary, genres, tags, authors, cover, status, type
        case rusName = "rus_name"
        case engName = "eng_name"
        case slugUrl = "slug_url"
        case otherNames
        case episodesCount = "episodes_count"
        case rateAvg = "rate_avg"
        case ageRestriction
        case releaseDateString
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decode(Int.self, forKey: .id)
        name = try? c.decode(String.self, forKey: .name)
        rusName = try? c.decode(String.self, forKey: .rusName)
        engName = try? c.decode(String.self, forKey: .engName)
        slugUrl = try? c.decode(String.self, forKey: .slugUrl)
        cover = try? c.decode(Cover.self, forKey: .cover)
        summary = (try? c.decode(RichText.self, forKey: .summary))?.text
        genres = try? c.decode([NamedItem].self, forKey: .genres)
        tags = try? c.decode([NamedItem].self, forKey: .tags)
        authors = try? c.decode([NamedItem].self, forKey: .authors)
        otherNames = try? c.decode([String].self, forKey: .otherNames)
        episodesCount = try? c.decode(Int.self, forKey: .episodesCount)
        status = try? c.decode(NamedItem.self, forKey: .status)
        type = try? c.decode(NamedItem.self, forKey: .type)
        ageRestriction = try? c.decode(NamedItem.self, forKey: .ageRestriction)
        releaseDateString = try? c.decode(String.self, forKey: .releaseDateString)
        let rk = try? decoder.container(keyedBy: RatingKeys.self)
        var votes = rk.flatMap { try? $0.decode(RatingBox.self, forKey: .rating) }?.votes
        if votes == nil, let rk {
            if let n = try? rk.decode(Int.self, forKey: .rate) { votes = n }
            else if let sn = try? rk.decode(String.self, forKey: .rate), let n = Int(sn) { votes = n }
        }
        rateVotes = votes
        var ra: String?
        if let s = try? c.decode(String.self, forKey: .rateAvg) { ra = s }
        else if let d = try? c.decode(Double.self, forKey: .rateAvg) { ra = String(format: "%.1f", d) }
        else if let rk, let rb = try? rk.decode(RatingBox.self, forKey: .rating), let av = rb.average { ra = av }
        if let r = ra, let d = Double(r.replacingOccurrences(of: ",", with: ".")), d <= 0 { ra = nil }
        rateAvg = ra
    }
}
