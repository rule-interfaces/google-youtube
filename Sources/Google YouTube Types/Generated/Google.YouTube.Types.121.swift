import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThumbnailDetails: Hashable, Sendable, JSON.Coded {
        public var `default`: Google.YouTube.Thumbnail?
        public var fhd: Google.YouTube.Thumbnail?
        public var high: Google.YouTube.Thumbnail?
        public var maxres: Google.YouTube.Thumbnail?
        public var medium: Google.YouTube.Thumbnail?
        public var qhd: Google.YouTube.Thumbnail?
        @Named("shortsAspectRatio")
        public var shortsAspectRatio: Google.YouTube.Thumbnail?
        public var standard: Google.YouTube.Thumbnail?
        public var uhd: Google.YouTube.Thumbnail?

        public init(
            default: Google.YouTube.Thumbnail? = nil,
            fhd: Google.YouTube.Thumbnail? = nil,
            high: Google.YouTube.Thumbnail? = nil,
            maxres: Google.YouTube.Thumbnail? = nil,
            medium: Google.YouTube.Thumbnail? = nil,
            qhd: Google.YouTube.Thumbnail? = nil,
            shortsAspectRatio: Google.YouTube.Thumbnail? = nil,
            standard: Google.YouTube.Thumbnail? = nil,
            uhd: Google.YouTube.Thumbnail? = nil
        ) {
            self.`default` = `default`
            self.fhd = fhd
            self.high = high
            self.maxres = maxres
            self.medium = medium
            self.qhd = qhd
            self.shortsAspectRatio = shortsAspectRatio
            self.standard = standard
            self.uhd = uhd
        }
    }
}
