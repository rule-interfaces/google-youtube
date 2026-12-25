public import Byte

extension Google.YouTube.Path {
    public struct ChannelBanners: Sendable {
        let contract: Google.YouTube.API
        public var insert: Google.YouTube.Path.ChannelBanners.Insert { .init(contract: contract) }

        public struct Insert: Sendable {
            let contract: Google.YouTube.API
            public var upload: Google.YouTube.Path.ChannelBanners.Insert.Upload { .init(contract: contract) }
            public func create(
                _ query: Google.YouTube.API.ChannelBanners.Insert.Request.CreateQuery,
                _ request: Google.YouTube.API.ChannelBanners.Insert.Request.Create
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelBannerResource { try await self.contract.channelBanners.insert.create(query, request) }

            public struct Upload: Sendable {
                let contract: Google.YouTube.API
                public func create(
                    _ query: Google.YouTube.API.ChannelBanners.Insert.Upload.Request.CreateQuery,
                    _ request: [Byte]
                ) async throws(Google.YouTube.Failure) -> Google.YouTube.ChannelBannerResource { try await self.contract.channelBanners.insert.upload.create(query, request) }
            }
        }
    }
}
