import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatGiftDetails: Hashable, Sendable, JSON.Coded {
        @Named("giftName")
        public var giftName: String?
        @Named("giftDuration")
        public var giftDuration: String?
        @Named("jewelsAmount")
        public var jewelsAmount: Int64?
        @Named("hasVisualEffect")
        public var hasVisualEffect: Bool?
        public var language: String?
        @Named("comboCount")
        public var comboCount: Int64?
        @Named("giftUrl")
        public var giftUrl: String?
        @Named("altText")
        public var altText: String?

        public init(
            giftName: String? = nil,
            giftDuration: String? = nil,
            jewelsAmount: Int64? = nil,
            hasVisualEffect: Bool? = nil,
            language: String? = nil,
            comboCount: Int64? = nil,
            giftUrl: String? = nil,
            altText: String? = nil
        ) {
            self.giftName = giftName
            self.giftDuration = giftDuration
            self.jewelsAmount = jewelsAmount
            self.hasVisualEffect = hasVisualEffect
            self.language = language
            self.comboCount = comboCount
            self.giftUrl = giftUrl
            self.altText = altText
        }
    }
}
