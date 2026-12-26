public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoAbuseReportSecondaryReason: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var label: String?

        public init(id: String? = nil, label: String? = nil) {
            self.id = id
            self.label = label
        }
    }
}
