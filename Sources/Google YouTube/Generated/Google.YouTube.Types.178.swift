import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoAbuseReportReasonSnippet: Hashable, Sendable, JSON.Coded {
        public var label: String?
        @Named("secondaryReasons")
        public var secondaryReasons: [Google.YouTube.VideoAbuseReportSecondaryReason]?

        public init(label: String? = nil, secondaryReasons: [Google.YouTube.VideoAbuseReportSecondaryReason]? = nil) {
            self.label = label
            self.secondaryReasons = secondaryReasons
        }
    }
}
