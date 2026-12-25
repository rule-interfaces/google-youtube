import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatGiftDetails: Hashable, Sendable, JSON.Coded {
        @Named("altText")
        public var altText: String?
        @Named("comboCount")
        public var comboCount: Int64?
        @Named("giftDuration")
        public var giftDuration: String?
        @Named("giftName")
        public var giftName: String?
        @Named("giftUrl")
        public var giftUrl: String?
        @Named("hasVisualEffect")
        public var hasVisualEffect: Bool?
        @Named("jewelsAmount")
        public var jewelsAmount: Int64?
        public var language: String?

        public init(
            altText: String? = nil,
            comboCount: Int64? = nil,
            giftDuration: String? = nil,
            giftName: String? = nil,
            giftUrl: String? = nil,
            hasVisualEffect: Bool? = nil,
            jewelsAmount: Int64? = nil,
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
