import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoPlayer: Hashable, Sendable, JSON.Coded {
        @Named("embedHeight")
        public var embedHeight: String?
        @Named("embedHtml")
        public var embedHtml: String?
        @Named("embedWidth")
        public var embedWidth: String?

        public init(embedHeight: String? = nil, embedHtml: String? = nil, embedWidth: String? = nil) {
            self.embedHeight = embedHeight
            self.embedHtml = embedHtml
            self.embedWidth = embedWidth
        }
    }
}
