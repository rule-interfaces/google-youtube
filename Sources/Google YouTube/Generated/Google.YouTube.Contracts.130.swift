public import Coder
public import Google_YouTube_Types
public import IETF_RFC_3339

extension Google.YouTube.Path {
    public struct Search: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var search: Google.YouTube.Path.Search { .init(contract: contract) }
}

extension Google.YouTube.Path.Search {
    public func list(
        part: [String],
        channelId: String? = nil,
        channelType: GoogleYouTubeContracts.API.Search.Request.ListQuery.ChannelType? = nil,
        eventType: GoogleYouTubeContracts.API.Search.Request.ListQuery.EventType? = nil,
        forContentOwner: Bool? = nil,
        forDeveloper: Bool? = nil,
        forMine: Bool? = nil,
        location: String? = nil,
        locationRadius: String? = nil,
        maxResults: UInt32? = nil,
        onBehalfOfContentOwner: String? = nil,
        order: GoogleYouTubeContracts.API.Search.Request.ListQuery.Order? = nil,
        pageToken: String? = nil,
        publishedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        publishedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        q: String? = nil,
        regionCode: String? = nil,
        relevanceLanguage: String? = nil,
        safeSearch: GoogleYouTubeContracts.API.Search.Request.ListQuery.SafeSearch? = nil,
        topicId: String? = nil,
        type: [String]? = nil,
        videoCaption: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoCaption? = nil,
        videoCategoryId: String? = nil,
        videoDefinition: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoDefinition? = nil,
        videoDimension: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoDimension? = nil,
        videoDuration: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoDuration? = nil,
        videoEmbeddable: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoEmbeddable? = nil,
        videoLicense: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoLicense? = nil,
        videoPaidProductPlacement: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoPaidProductPlacement? = nil,
        videoSyndicated: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoSyndicated? = nil,
        videoType: GoogleYouTubeContracts.API.Search.Request.ListQuery.VideoType? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.SearchListResponse {
        try await self.contract.search.list(
            GoogleYouTubeContracts.API.Search.Request.ListQuery(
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
                videoType: videoType,
                fields: fields
            )
        )
    }
}
