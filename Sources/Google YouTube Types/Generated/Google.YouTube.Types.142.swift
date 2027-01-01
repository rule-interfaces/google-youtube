import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatMessageDeletedDetails: Hashable, Sendable, JSON.Coded {
        @Named("deletedMessageId")
        public var deletedMessageId: String?

        public init(deletedMessageId: String? = nil) {
            self.deletedMessageId = deletedMessageId
        }
    }
}
