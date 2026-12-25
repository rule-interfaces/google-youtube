import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatTextMessageDetails: Hashable, Sendable, JSON.Coded {
        @Named("messageText")
        public var messageText: String?

        public init(messageText: String? = nil) {
            self.messageText = messageText
        }
    }
}
