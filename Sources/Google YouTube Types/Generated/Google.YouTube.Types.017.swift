public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoPlayer: Hashable, Sendable, JSON.Coded {
        @Named("embedHeight")
        public var embedHeight: Coder::Coder.Text<Int64>?
        @Named("embedHtml")
        public var embedHtml: String?
        @Named("embedWidth")
        public var embedWidth: Coder::Coder.Text<Int64>?

        public init(embedHeight: Coder::Coder.Text<Int64>? = nil, embedHtml: String? = nil, embedWidth: Coder::Coder.Text<Int64>? = nil) {
            self.embedHeight = embedHeight
            self.embedHtml = embedHtml
            self.embedWidth = embedWidth
        }
    }
}
