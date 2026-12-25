import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveChatPollDetailsPollMetadataPollOption: Hashable, Sendable, JSON.Coded {
        @Named("optionText")
        public var optionText: String?
        public var tally: String?

        public init(optionText: String? = nil, tally: String? = nil) {
            self.optionText = optionText
            self.tally = tally
        }
    }
}
