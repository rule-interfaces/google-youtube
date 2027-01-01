import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReport: Hashable, Sendable, JSON.Coded {
        @Named("abuseTypes")
        public var abuseTypes: [Google.YouTube.AbuseType]?
        public var description: String?
        @Named("relatedEntities")
        public var relatedEntities: [Google.YouTube.RelatedEntity]?
        public var subject: Google.YouTube.Entity?

        public init(abuseTypes: [Google.YouTube.AbuseType]? = nil, description: String? = nil, relatedEntities: [Google.YouTube.RelatedEntity]? = nil, subject: Google.YouTube.Entity? = nil) {
            self.abuseTypes = abuseTypes
            self.description = description
            self.relatedEntities = relatedEntities
            self.subject = subject
        }
    }
}
