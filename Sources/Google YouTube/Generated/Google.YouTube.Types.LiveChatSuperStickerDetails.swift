import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatSuperStickerDetails: Hashable, Sendable, JSON.Coded {
        @Named("superStickerMetadata")
        public var superStickerMetadata: Google.YouTube.SuperStickerMetadata?
        @Named("amountDisplayString")
        public var amountDisplayString: String?
        public var tier: Int64?
        @Named("amountMicros")
        public var amountMicros: String?
        public var currency: String?

        public init(superStickerMetadata: Google.YouTube.SuperStickerMetadata? = nil, amountDisplayString: String? = nil, tier: Int64? = nil, amountMicros: String? = nil, currency: String? = nil) {
            self.superStickerMetadata = superStickerMetadata
            self.amountDisplayString = amountDisplayString
            self.tier = tier
            self.amountMicros = amountMicros
            self.currency = currency
        }
    }
}
