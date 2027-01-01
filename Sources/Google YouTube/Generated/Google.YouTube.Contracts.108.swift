public import Google_YouTube_Types

extension Google.YouTube.Path {
    public struct Channels: Sendable {
        package let contract: GoogleYouTubeContracts.API
    }
}

extension Google.YouTube.Path {
    public var channels: Google.YouTube.Path.Channels { .init(contract: contract) }
}

extension Google.YouTube.Path.Channels {
    public func list(
        part: [String],
        categoryId: String? = nil,
        forHandle: String? = nil,
        forUsername: String? = nil,
        hl: String? = nil,
        id: [String]? = nil,
        managedByMe: Bool? = nil,
        maxResults: UInt32? = nil,
        mine: Bool? = nil,
        mySubscribers: Bool? = nil,
        onBehalfOfContentOwner: String? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelListResponse {
        try await self.contract.channels.list(
            GoogleYouTubeContracts.API.Channels.Request.ListQuery(
                part: part,
                categoryId: categoryId,
                forHandle: forHandle,
                forUsername: forUsername,
                hl: hl,
                id: id,
                managedByMe: managedByMe,
                maxResults: maxResults,
                mine: mine,
                mySubscribers: mySubscribers,
                onBehalfOfContentOwner: onBehalfOfContentOwner,
                pageToken: pageToken,
                fields: fields
            )
        )
    }

    public func replace(
        part: [String],
        onBehalfOfContentOwner: String? = nil,
        fields: String? = nil,
        auditDetails: Google.YouTube.ChannelAuditDetails? = nil,
        brandingSettings: Google.YouTube.ChannelBrandingSettings? = nil,
        contentDetails: Google.YouTube.ChannelContentDetails? = nil,
        contentOwnerDetails: Google.YouTube.ChannelContentOwnerDetails? = nil,
        conversionPings: Google.YouTube.ChannelConversionPings? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        localizations: [String: Google.YouTube.ChannelLocalization]? = nil,
        snippet: Google.YouTube.ChannelSnippet? = nil,
        statistics: Google.YouTube.ChannelStatistics? = nil,
        status: Google.YouTube.ChannelStatus? = nil,
        topicDetails: Google.YouTube.ChannelTopicDetails? = nil
    ) async throws(Google.YouTube.Failure) -> Google.YouTube.Channel {
        try await self.contract.channels.replace(
            GoogleYouTubeContracts.API.Channels.Request.ReplaceQuery(part: part, onBehalfOfContentOwner: onBehalfOfContentOwner, fields: fields),
            GoogleYouTubeContracts.API.Channels.Request.Replace(
                auditDetails: auditDetails,
                brandingSettings: brandingSettings,
                contentDetails: contentDetails,
                contentOwnerDetails: contentOwnerDetails,
                conversionPings: conversionPings,
                etag: etag,
                id: id,
                kind: kind,
                localizations: localizations,
                snippet: snippet,
                statistics: statistics,
                status: status,
                topicDetails: topicDetails
            )
        )
    }
}
