import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube.Thumbnail {
    @Coded(nulls: .omitted)
    public struct Details: JSON.Coded, Sendable, Hashable {
        @Named("default")
        public var small: Google.YouTube.Thumbnail?
        public var medium: Google.YouTube.Thumbnail?
        public var high: Google.YouTube.Thumbnail?
        public var standard: Google.YouTube.Thumbnail?
        public var maxres: Google.YouTube.Thumbnail?

        public init(
            small: Google.YouTube.Thumbnail? = nil,
            medium: Google.YouTube.Thumbnail? = nil,
            high: Google.YouTube.Thumbnail? = nil,
            standard: Google.YouTube.Thumbnail? = nil,
            maxres: Google.YouTube.Thumbnail? = nil
        ) {
            self.small = small
            self.medium = medium
            self.high = high
            self.standard = standard
            self.maxres = maxres
        }
    }
}
