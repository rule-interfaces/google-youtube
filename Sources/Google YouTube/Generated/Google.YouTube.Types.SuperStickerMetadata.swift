import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuperStickerMetadata: Hashable, Sendable, JSON.Coded {
        @Named("altTextLanguage")
        public var altTextLanguage: String?
        @Named("altText")
        public var altText: String?
        @Named("stickerId")
        public var stickerId: String?

        public init(altTextLanguage: String? = nil, altText: String? = nil, stickerId: String? = nil) {
            self.altTextLanguage = altTextLanguage
            self.altText = altText
            self.stickerId = stickerId
        }
    }
}
