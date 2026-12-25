public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelSectionTargeting: Hashable, Sendable, JSON.Coded {
        public var languages: [String]?
        public var countries: [String]?
        public var regions: [String]?

        public init(languages: [String]? = nil, countries: [String]? = nil, regions: [String]? = nil) {
            self.languages = languages
            self.countries = countries
            self.regions = regions
        }
    }
}
