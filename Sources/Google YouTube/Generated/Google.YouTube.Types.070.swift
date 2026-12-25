import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistPlayer: Hashable, Sendable, JSON.Coded {
        @Named("embedHtml")
        public var embedHtml: String?

        public init(embedHtml: String? = nil) {
            self.embedHtml = embedHtml
        }
    }
}
