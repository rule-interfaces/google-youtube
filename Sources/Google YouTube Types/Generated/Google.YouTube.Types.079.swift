import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveStreamContentDetails: Hashable, Sendable, JSON.Coded {
        @Named("closedCaptionsIngestionUrl")
        public var closedCaptionsIngestionUrl: String?
        @Named("isReusable")
        public var isReusable: Bool?

        public init(closedCaptionsIngestionUrl: String? = nil, isReusable: Bool? = nil) {
            self.closedCaptionsIngestionUrl = closedCaptionsIngestionUrl
            self.isReusable = isReusable
        }
    }
}
