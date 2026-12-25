public import Byte

extension Google.YouTube.Path {
    public struct Videos: Sendable {
        let contract: Google.YouTube.API
        public var getRating: Google.YouTube.Path.Videos.GetRating { .init(contract: contract) }
        public var upload: Google.YouTube.Path.Videos.Upload { .init(contract: contract) }
        public var rate: Google.YouTube.Path.Videos.Rate { .init(contract: contract) }
        public var reportAbuse: Google.YouTube.Path.Videos.ReportAbuse { .init(contract: contract) }
        public func get(
            part: [String],
            chart: Google.YouTube.API.Videos.Request.GetQuery.Chart? = nil,
            hl: String? = nil,
            id: [String]? = nil,
            locale: String? = nil,
            maxHeight: Int64? = nil,
            maxResults: Int64? = nil,
            maxWidth: Int64? = nil,
            myRating: Google.YouTube.API.Videos.Request.GetQuery.MyRating? = nil,
            onBehalfOfContentOwner: String? = nil,
            pageToken: String? = nil,
            regionCode: String? = nil,
            videoCategoryId: String? = nil
        ) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoListResponse {
            try await self.contract.videos.get(
                Google.YouTube.API.Videos.Request.GetQuery(
                    part: part,
                    chart: chart,
                    hl: hl,
                    id: id,
                    locale: locale,
                    maxHeight: maxHeight,
                    maxResults: maxResults,
                    maxWidth: maxWidth,
                    myRating: myRating,
                    onBehalfOfContentOwner: onBehalfOfContentOwner,
                    pageToken: pageToken,
                    regionCode: regionCode,
                    videoCategoryId: videoCategoryId
                )
            )
        }
        public func create(_ query: Google.YouTube.API.Videos.Request.CreateQuery, _ request: Google.YouTube.API.Videos.Request.Create) async throws(Google.YouTube.Failure) -> Google.YouTube.Video {
            try await self.contract.videos.create(query, request)
        }
        public func replace(_ query: Google.YouTube.API.Videos.Request.ReplaceQuery, _ request: Google.YouTube.API.Videos.Request.Replace) async throws(Google.YouTube.Failure) -> Google.YouTube.Video
        { try await self.contract.videos.replace(query, request) }
        public func delete(id: String, onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) {
            try await self.contract.videos.delete(Google.YouTube.API.Videos.Request.DeleteQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
        }

        public struct GetRating: Sendable {
            let contract: Google.YouTube.API
            public func get(id: [String], onBehalfOfContentOwner: String? = nil) async throws(Google.YouTube.Failure) -> Google.YouTube.VideoGetRatingResponse {
                try await self.contract.videos.getRating.get(Google.YouTube.API.Videos.GetRating.Request.GetQuery(id: id, onBehalfOfContentOwner: onBehalfOfContentOwner))
            }
        }

        public struct Upload: Sendable {
            let contract: Google.YouTube.API
            public func create(_ query: Google.YouTube.API.Videos.Upload.Request.CreateQuery, _ request: [Byte]) async throws(Google.YouTube.Failure) -> Google.YouTube.Video {
                try await self.contract.videos.upload.create(query, request)
            }
        }

        public struct Rate: Sendable {
            let contract: Google.YouTube.API
            public func create(id: String, rating: Google.YouTube.API.Videos.Rate.Request.CreateQuery.Rating) async throws(Google.YouTube.Failure) {
                try await self.contract.videos.rate.create(Google.YouTube.API.Videos.Rate.Request.CreateQuery(id: id, rating: rating))
            }
        }

        public struct ReportAbuse: Sendable {
            let contract: Google.YouTube.API
            public func create(_ query: Google.YouTube.API.Videos.ReportAbuse.Request.CreateQuery, _ request: Google.YouTube.API.Videos.ReportAbuse.Request.Create) async throws(Google.YouTube.Failure)
            { try await self.contract.videos.reportAbuse.create(query, request) }
        }
    }
}
