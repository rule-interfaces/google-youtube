import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension Google.YouTube.Video {
    @Memberwise
    @Coded(nulls: .omitted)
    public struct Status: JSON.Coded, Sendable, Hashable {
        @Named("uploadStatus")
        public var upload: Upload? = nil
        @Named("privacyStatus")
        public var privacy: Privacy? = nil
        @Named("rejectionReason")
        public var rejection: String? = nil
        @Named("failureReason")
        public var failure: String? = nil
        public var selfDeclaredMadeForKids: Bool?
        public var embeddable: Bool?
    }
}
