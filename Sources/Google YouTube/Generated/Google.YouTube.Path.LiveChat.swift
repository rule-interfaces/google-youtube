extension Google.YouTube.Path {
    public struct LiveChat: Sendable {
        let contract: Google.YouTube.API
        public var moderators: Google.YouTube.Path.LiveChat.Moderators { .init(contract: contract) }
        public var messages: Google.YouTube.Path.LiveChat.Messages { .init(contract: contract) }
        public var bans: Google.YouTube.Path.LiveChat.Bans { .init(contract: contract) }

        public struct Moderators: Sendable {
            let contract: Google.YouTube.API
            public func get(liveChatId: String, part: [String], pageToken: String? = nil, maxResults: Int64? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatModeratorListResponse
            {
                try await self.contract.liveChat.moderators.get(
                    Google.YouTube.API.LiveChat.Moderators.Request.GetQuery(liveChatId: liveChatId, part: part, pageToken: pageToken, maxResults: maxResults)
                )
            }
            public func create(
                _ query: Google.YouTube.API.LiveChat.Moderators.Request.CreateQuery,
                _ request: Google.YouTube.API.LiveChat.Moderators.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatModerator { try await self.contract.liveChat.moderators.create(query, request) }
            public func delete(id: String) async throws(Google.YouTube.Failure) {
                try await self.contract.liveChat.moderators.delete(Google.YouTube.API.LiveChat.Moderators.Request.DeleteQuery(id: id))
            }
        }

        public struct Messages: Sendable {
            let contract: Google.YouTube.API
            public var transition: Google.YouTube.Path.LiveChat.Messages.Transition { .init(contract: contract) }
            public var stream: Google.YouTube.Path.LiveChat.Messages.Stream { .init(contract: contract) }
            public func get(
                part: [String],
                liveChatId: String,
                profileImageSize: Int64? = nil,
                maxResults: Int64? = nil,
                pageToken: String? = nil,
                hl: String? = nil
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatMessageListResponse {
                try await self.contract.liveChat.messages.get(
                    Google.YouTube.API.LiveChat.Messages.Request.GetQuery(part: part, liveChatId: liveChatId, profileImageSize: profileImageSize, maxResults: maxResults, pageToken: pageToken, hl: hl)
                )
            }
            public func create(
                _ query: Google.YouTube.API.LiveChat.Messages.Request.CreateQuery,
                _ request: Google.YouTube.API.LiveChat.Messages.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatMessage { try await self.contract.liveChat.messages.create(query, request) }
            public func delete(id: String) async throws(Google.YouTube.Failure) { try await self.contract.liveChat.messages.delete(Google.YouTube.API.LiveChat.Messages.Request.DeleteQuery(id: id)) }

            public struct Transition: Sendable {
                let contract: Google.YouTube.API
                public func create(
                    id: String? = nil,
                    status: Google.YouTube.API.LiveChat.Messages.Transition.Request.CreateQuery.Status? = nil
                ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatMessage {
                    try await self.contract.liveChat.messages.transition.create(Google.YouTube.API.LiveChat.Messages.Transition.Request.CreateQuery(id: id, status: status))
                }
            }

            public struct Stream: Sendable {
                let contract: Google.YouTube.API
                public func get(
                    part: [String]? = nil,
                    liveChatId: String? = nil,
                    hl: String? = nil,
                    maxResults: Int64? = nil,
                    profileImageSize: Int64? = nil,
                    pageToken: String? = nil
                ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatMessageListResponse {
                    try await self.contract.liveChat.messages.stream.get(
                        Google.YouTube.API.LiveChat.Messages.Stream.Request.GetQuery(
                            part: part,
                            liveChatId: liveChatId,
                            hl: hl,
                            maxResults: maxResults,
                            profileImageSize: profileImageSize,
                            pageToken: pageToken
                        )
                    )
                }
            }
        }

        public struct Bans: Sendable {
            let contract: Google.YouTube.API
            public func create(
                _ query: Google.YouTube.API.LiveChat.Bans.Request.CreateQuery,
                _ request: Google.YouTube.API.LiveChat.Bans.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatBan { try await self.contract.liveChat.bans.create(query, request) }
            public func delete(id: String) async throws(Google.YouTube.Failure) { try await self.contract.liveChat.bans.delete(Google.YouTube.API.LiveChat.Bans.Request.DeleteQuery(id: id)) }
        }
    }
}
