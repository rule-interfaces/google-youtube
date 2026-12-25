import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoPlayer: Hashable, Sendable, JSON.Coded {
        @Named("embedWidth")
        public var embedWidth: String?
        @Named("embedHtml")
        public var embedHtml: String?
        @Named("embedHeight")
        public var embedHeight: String?

        public init(embedWidth: String? = nil, embedHtml: String? = nil, embedHeight: String? = nil) {
            self.embedWidth = embedWidth
            self.embedHtml = embedHtml
            self.embedHeight = embedHeight
        }
    }
}
