public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct VideoAbuseReportReasons: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var videoAbuseReportReasons: Google.YouTube.Path.VideoAbuseReportReasons { .init(contract: contract) }
}

extension Google.YouTube.Path.VideoAbuseReportReasons {
    public func list(part: [String], hl: String? = nil, fields: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoAbuseReportReasonListResponse {
        try await self.contract.videoAbuseReportReasons.list(GoogleYouTubeContracts.API.VideoAbuseReportReasons.Request.ListQuery(part: part, hl: hl, fields: fields))
    }
}
