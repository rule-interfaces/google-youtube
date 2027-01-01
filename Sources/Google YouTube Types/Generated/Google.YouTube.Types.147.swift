public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatSuperStickerDetails: Hashable, Sendable, JSON.Coded {
        @Named("amountDisplayString")
        public var amountDisplayString: String?
        @Named("amountMicros")
        public var amountMicros: Coder::Coder.Text<UInt64>?
        public var currency: String?
        @Named("superStickerMetadata")
        public var superStickerMetadata: Google.YouTube.SuperStickerMetadata?
        public var tier: UInt32?

        public init(
            amountDisplayString: String? = nil,
            amountMicros: Coder::Coder.Text<UInt64>? = nil,
            currency: String? = nil,
            superStickerMetadata: Google.YouTube.SuperStickerMetadata? = nil,
            tier: UInt32? = nil
        ) {
            self.amountDisplayString = amountDisplayString
            self.amountMicros = amountMicros
            self.currency = currency
            self.superStickerMetadata = superStickerMetadata
            self.tier = tier
        }
    }
}
