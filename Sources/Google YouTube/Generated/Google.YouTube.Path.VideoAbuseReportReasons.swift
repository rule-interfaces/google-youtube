extension Google.YouTube.Path {
    public struct VideoAbuseReportReasons: Sendable {
        let contract: Google.YouTube.API
        public func get(part: [String], hl: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoAbuseReportReasonListResponse {
            try await self.contract.videoAbuseReportReasons.get(Google.YouTube.API.VideoAbuseReportReasons.Request.GetQuery(part: part, hl: hl))
        }
    }
}
