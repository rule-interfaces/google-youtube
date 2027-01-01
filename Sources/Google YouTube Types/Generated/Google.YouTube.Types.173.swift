import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuperStickerMetadata: Hashable, Sendable, JSON.Coded {
        @Named("altText")
        public var altText: String?
        @Named("altTextLanguage")
        public var altTextLanguage: String?
        @Named("stickerId")
        public var stickerId: String?

        public init(altText: String? = nil, altTextLanguage: String? = nil, stickerId: String? = nil) {
            self.altText = altText
            self.altTextLanguage = altTextLanguage
            self.stickerId = stickerId
        }
    }
}
