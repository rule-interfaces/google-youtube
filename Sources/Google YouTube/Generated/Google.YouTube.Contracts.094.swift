public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct AbuseReports: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var abuseReports: Google.YouTube.Path.AbuseReports { .init(contract: contract) }
}

extension Google.YouTube.Path.AbuseReports {
    public func create(
        part: [String],
        fields: String? = nil,
        abuseTypes: [Google.YouTube.AbuseType]? = nil,
        description: String? = nil,
        relatedEntities: [Google.YouTube.RelatedEntity]? = nil,
        subject: Google.YouTube.Entity? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.AbuseReport {
        try await self.contract.abuseReports.create(
            GoogleYouTubeContracts.API.AbuseReports.Request.CreateQuery(part: part, fields: fields),
            GoogleYouTubeContracts.API.AbuseReports.Request.Create(abuseTypes: abuseTypes, description: description, relatedEntities: relatedEntities, subject: subject)
        )
    }
}
