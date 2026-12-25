import Coder_Macros
public import IETF_RFC_5646
public import JSON
public import JSON_Macros
import Product_Macro

extension Google.YouTube.Video {
    @Memberwise
    @Coded(nulls: .omitted)
    public struct Snippet: JSON.Coded, Sendable, Hashable {
        @Absent("")
        public var title: String
        @Absent("")
        public var description: String
        public var categoryId: String?
        @Named("defaultLanguage")
        public var language: IETF.RFC.`5646`.Tag? = nil
        @Named("defaultAudioLanguage")
        public var audio: IETF.RFC.`5646`.Tag? = nil
    }
}
