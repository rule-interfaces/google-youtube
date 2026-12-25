import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThumbnailDetails: Hashable, Sendable, JSON.Coded {
        public var fhd: Google.YouTube.Thumbnail?
        public var standard: Google.YouTube.Thumbnail?
        public var medium: Google.YouTube.Thumbnail?
        public var high: Google.YouTube.Thumbnail?
        public var qhd: Google.YouTube.Thumbnail?
        public var `default`: Google.YouTube.Thumbnail?
        @Named("shortsAspectRatio")
        public var shortsAspectRatio: Google.YouTube.Thumbnail?
        public var uhd: Google.YouTube.Thumbnail?
        public var maxres: Google.YouTube.Thumbnail?

        public init(
            fhd: Google.YouTube.Thumbnail? = nil,
            standard: Google.YouTube.Thumbnail? = nil,
            medium: Google.YouTube.Thumbnail? = nil,
            high: Google.YouTube.Thumbnail? = nil,
            qhd: Google.YouTube.Thumbnail? = nil,
            `default`: Google.YouTube.Thumbnail? = nil,
            shortsAspectRatio: Google.YouTube.Thumbnail? = nil,
            uhd: Google.YouTube.Thumbnail? = nil,
            maxres: Google.YouTube.Thumbnail? = nil
        ) {
            self.fhd = fhd
            self.standard = standard
            self.medium = medium
            self.high = high
            self.qhd = qhd
            self.`default` = `default`
            self.shortsAspectRatio = shortsAspectRatio
            self.uhd = uhd
            self.maxres = maxres
        }
    }
}
