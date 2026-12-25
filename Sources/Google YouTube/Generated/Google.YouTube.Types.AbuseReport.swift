import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReport: Hashable, Sendable, JSON.Coded {
        public var subject: Google.YouTube.Entity?
        public var description: String?
        @Named("relatedEntities")
        public var relatedEntities: [Google.YouTube.RelatedEntity]?
        @Named("abuseTypes")
        public var abuseTypes: [Google.YouTube.AbuseType]?

        public init(subject: Google.YouTube.Entity? = nil, description: String? = nil, relatedEntities: [Google.YouTube.RelatedEntity]? = nil, abuseTypes: [Google.YouTube.AbuseType]? = nil) {
            self.subject = subject
            self.description = description
            self.relatedEntities = relatedEntities
            self.abuseTypes = abuseTypes
        }
    }
}
