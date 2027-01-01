public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSectionTargeting: Hashable, Sendable, JSON.Coded {
        public var countries: [String]?
        public var languages: [String]?
        public var regions: [String]?

        public init(countries: [String]? = nil, languages: [String]? = nil, regions: [String]? = nil) {
            self.countries = countries
            self.languages = languages
            self.regions = regions
        }
    }
}
