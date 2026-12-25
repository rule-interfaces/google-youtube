public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoAbuseReportSecondaryReason: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var id: String?

        public init(label: String? = nil, id: String? = nil) {
            self.label = label
            self.id = id
        }
    }
}
