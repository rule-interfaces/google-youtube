import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatMessageRetractedDetails: Hashable, Sendable, JSON.Coded {
        @Named("retractedMessageId")
        public var retractedMessageId: String?

        public init(retractedMessageId: String? = nil) {
            self.retractedMessageId = retractedMessageId
        }
    }
}
