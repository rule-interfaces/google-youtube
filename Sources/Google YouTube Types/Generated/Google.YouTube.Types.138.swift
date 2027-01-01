public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatGiftDetails: Hashable, Sendable, JSON.Coded {
        @Named("altText")
        public var altText: String?
        @Named("comboCount")
        public var comboCount: Int32?
        @Named("giftDuration")
        public var giftDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("giftName")
        public var giftName: String?
        @Named("giftUrl")
        public var giftUrl: String?
        @Named("hasVisualEffect")
        public var hasVisualEffect: Bool?
        @Named("jewelsAmount")
        public var jewelsAmount: Int32?
        public var language: String?

        public init(
            altText: String? = nil,
            comboCount: Int32? = nil,
            giftDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            giftName: String? = nil,
            giftUrl: String? = nil,
            hasVisualEffect: Bool? = nil,
            jewelsAmount: Int32? = nil,
            language: String? = nil
        ) {
            self.altText = altText
            self.comboCount = comboCount
            self.giftDuration = giftDuration
            self.giftName = giftName
            self.giftUrl = giftUrl
            self.hasVisualEffect = hasVisualEffect
            self.jewelsAmount = jewelsAmount
            self.language = language
        }
    }
}
