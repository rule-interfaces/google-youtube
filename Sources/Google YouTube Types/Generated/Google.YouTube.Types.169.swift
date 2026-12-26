import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatPollDetailsPollMetadata: Hashable, Sendable, JSON.Coded {
        public var options: [Google.YouTube.LiveChatPollDetailsPollMetadataPollOption]?
        @Named("questionText")
        public var questionText: String?

        public init(options: [Google.YouTube.LiveChatPollDetailsPollMetadataPollOption]? = nil, questionText: String? = nil) {
            self.options = options
            self.questionText = questionText
        }
    }
}
