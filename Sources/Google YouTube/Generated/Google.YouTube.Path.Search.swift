extension Google.YouTube.Path {
    public struct Search: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            videoDuration: Google.YouTube.API.Search.Request.GetQuery.VideoDuration? = nil,
            videoType: Google.YouTube.API.Search.Request.GetQuery.VideoType? = nil,
            videoCategoryId: String? = nil,
            publishedBefore: String? = nil,
            type: [String]? = nil,
            videoEmbeddable: Google.YouTube.API.Search.Request.GetQuery.VideoEmbeddable? = nil,
            relevanceLanguage: String? = nil,
            regionCode: String? = nil,
            videoDimension: Google.YouTube.API.Search.Request.GetQuery.VideoDimension? = nil,
            q: String? = nil,
            location: String? = nil,
            forContentOwner: Bool? = nil,
            locationRadius: String? = nil,
            videoDefinition: Google.YouTube.API.Search.Request.GetQuery.VideoDefinition? = nil,
            order: Google.YouTube.API.Search.Request.GetQuery.Order? = nil,
            publishedAfter: String? = nil,
            onBehalfOfContentOwner: String? = nil,
            channelType: Google.YouTube.API.Search.Request.GetQuery.ChannelType? = nil,
            videoLicense: Google.YouTube.API.Search.Request.GetQuery.VideoLicense? = nil,
            videoSyndicated: Google.YouTube.API.Search.Request.GetQuery.VideoSyndicated? = nil,
            maxResults: Int64? = nil,
            pageToken: String? = nil,
            eventType: Google.YouTube.API.Search.Request.GetQuery.EventType? = nil,
            safeSearch: Google.YouTube.API.Search.Request.GetQuery.SafeSearch? = nil,
            topicId: String? = nil,
            videoPaidProductPlacement: Google.YouTube.API.Search.Request.GetQuery.VideoPaidProductPlacement? = nil,
            forDeveloper: Bool? = nil,
            forMine: Bool? = nil,
            channelId: String? = nil,
            videoCaption: Google.YouTube.API.Search.Request.GetQuery.VideoCaption? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.SearchListResponse {
            try await self.contract.search.get(
                Google.YouTube.API.Search.Request.GetQuery(
                    part: part,
                    videoDuration: videoDuration,
                    videoType: videoType,
                    videoCategoryId: videoCategoryId,
                    publishedBefore: publishedBefore,
                    type: type,
                    videoEmbeddable: videoEmbeddable,
                    relevanceLanguage: relevanceLanguage,
                    regionCode: regionCode,
                    videoDimension: videoDimension,
                    q: q,
                    location: location,
                    forContentOwner: forContentOwner,
                    locationRadius: locationRadius,
                    videoDefinition: videoDefinition,
                    order: order,
                    publishedAfter: publishedAfter,
                    onBehalfOfContentOwner: onBehalfOfContentOwner,
                    channelType: channelType,
                    videoLicense: videoLicense,
                    videoSyndicated: videoSyndicated,
                    maxResults: maxResults,
                    pageToken: pageToken,
                    eventType: eventType,
                    safeSearch: safeSearch,
                    topicId: topicId,
                    videoPaidProductPlacement: videoPaidProductPlacement,
                    forDeveloper: forDeveloper,
                    forMine: forMine,
                    channelId: channelId,
                    videoCaption: videoCaption
                )
            )
        }
    }
}
