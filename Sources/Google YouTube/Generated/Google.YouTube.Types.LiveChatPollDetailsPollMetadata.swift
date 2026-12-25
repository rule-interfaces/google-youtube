import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatPollDetailsPollMetadata: Hashable, Sendable, JSON.Coded {
        @Named("questionText")
        public var questionText: String?
        public var options: [Google.YouTube.LiveChatPollDetailsPollMetadataPollOption]?

        public init(questionText: String? = nil, options: [Google.YouTube.LiveChatPollDetailsPollMetadataPollOption]? = nil) {
            self.questionText = questionText
            self.options = options
        }
    }
}
