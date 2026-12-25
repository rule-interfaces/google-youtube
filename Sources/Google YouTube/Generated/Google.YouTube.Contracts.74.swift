extension Google.YouTube.Path {
    public struct Search: Sendable {
        let contract: Google.YouTube.API
        public func get(
            part: [String],
            channelId: String? = nil,
            channelType: Google.YouTube.API.Search.Request.GetQuery.ChannelType? = nil,
            eventType: Google.YouTube.API.Search.Request.GetQuery.EventType? = nil,
            forContentOwner: Bool? = nil,
            forDeveloper: Bool? = nil,
            forMine: Bool? = nil,
            location: String? = nil,
            locationRadius: String? = nil,
            maxResults: Int64? = nil,
            onBehalfOfContentOwner: String? = nil,
            order: Google.YouTube.API.Search.Request.GetQuery.Order? = nil,
            pageToken: String? = nil,
            publishedAfter: String? = nil,
            publishedBefore: String? = nil,
            q: String? = nil,
            regionCode: String? = nil,
            relevanceLanguage: String? = nil,
            safeSearch: Google.YouTube.API.Search.Request.GetQuery.SafeSearch? = nil,
            topicId: String? = nil,
            type: [String]? = nil,
            videoCaption: Google.YouTube.API.Search.Request.GetQuery.VideoCaption? = nil,
            videoCategoryId: String? = nil,
            videoDefinition: Google.YouTube.API.Search.Request.GetQuery.VideoDefinition? = nil,
            videoDimension: Google.YouTube.API.Search.Request.GetQuery.VideoDimension? = nil,
            videoDuration: Google.YouTube.API.Search.Request.GetQuery.VideoDuration? = nil,
            videoEmbeddable: Google.YouTube.API.Search.Request.GetQuery.VideoEmbeddable? = nil,
            videoLicense: Google.YouTube.API.Search.Request.GetQuery.VideoLicense? = nil,
            videoPaidProductPlacement: Google.YouTube.API.Search.Request.GetQuery.VideoPaidProductPlacement? = nil,
            videoSyndicated: Google.YouTube.API.Search.Request.GetQuery.VideoSyndicated? = nil,
            videoType: Google.YouTube.API.Search.Request.GetQuery.VideoType? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.SearchListResponse {
            try await self.contract.search.get(
                Google.YouTube.API.Search.Request.GetQuery(
                    part: part,
                    channelId: channelId,
                    channelType: channelType,
                    eventType: eventType,
                    forContentOwner: forContentOwner,
                    forDeveloper: forDeveloper,
                    forMine: forMine,
                    location: location,
                    locationRadius: locationRadius,
                    maxResults: maxResults,
                    onBehalfOfContentOwner: onBehalfOfContentOwner,
                    order: order,
                    pageToken: pageToken,
                    publishedAfter: publishedAfter,
                    publishedBefore: publishedBefore,
                    q: q,
                    regionCode: regionCode,
                    relevanceLanguage: relevanceLanguage,
                    safeSearch: safeSearch,
                    topicId: topicId,
                    type: type,
                    videoCaption: videoCaption,
                    videoCategoryId: videoCategoryId,
                    videoDefinition: videoDefinition,
                    videoDimension: videoDimension,
                    videoDuration: videoDuration,
                    videoEmbeddable: videoEmbeddable,
                    videoLicense: videoLicense,
                    videoPaidProductPlacement: videoPaidProductPlacement,
                    videoSyndicated: videoSyndicated,
                    videoType: videoType
                )
            )
        }
    }
}
