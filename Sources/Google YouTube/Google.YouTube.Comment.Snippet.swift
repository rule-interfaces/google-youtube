public import Cardinal
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Macros
import Product_Macro

extension Google.YouTube.Comment {
    @Memberwise
    @Coded(nulls: .omitted)
    public struct Snippet: JSON.Coded, Sendable, Hashable {
        @Named("textOriginal")
        @Absent("")
        public var text: String
        @Named("authorDisplayName")
        @Absent("")
        public var author: String
        @Named("authorChannelId")
        public var channel: Author? = nil
        @Named("likeCount")
        public var likes: Cardinal? = nil
        @Named("publishedAt")
        public var published: IETF.RFC.`3339`.DateTime? = nil
        @Named("parentId")
        public var parent: String? = nil
    }
}
