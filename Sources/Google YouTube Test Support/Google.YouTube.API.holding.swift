#if !hasFeature(Embedded)
    public import Google_YouTube
    public import HTTP
    import Interface

    extension Google.YouTube.API {
        public static func holding(_ held: Google.YouTube.Holding) -> Self {
            let rest = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
            var api = rest
            api.videos = .init(
                batchGetStats: { input throws(Google.YouTube.Failure) in try await rest.videos.batchGetStats(input) },
                list: { input throws(Google.YouTube.Failure) in await held.videos(input.query) },
                create: { input throws(Google.YouTube.Failure) in try await rest.videos.create(input) },
                replace: { input throws(Google.YouTube.Failure) in try await held.replace(input.request) },
                delete: { input throws(Google.YouTube.Failure) in try await rest.videos.delete(input) },
                upload: rest.videos.upload,
                getRating: rest.videos.getRating,
                resumable: rest.videos.resumable,
                rate: rest.videos.rate,
                reportAbuse: rest.videos.reportAbuse
            )
            api.channels = .init(
                list: { _ throws(Google.YouTube.Failure) in .init(items: [held.channel]) },
                replace: { input throws(Google.YouTube.Failure) in try await rest.channels.replace(input) }
            )
            api.commentThreads = .init(
                list: { input throws(Google.YouTube.Failure) in await held.page(input.query) },
                create: { input throws(Google.YouTube.Failure) in try await rest.commentThreads.create(input) }
            )
            api.thumbnails = .init(
                set: .init(
                    create: { input throws(Google.YouTube.Failure) in try await rest.thumbnails.set.create(input) },
                    upload: .init(create: { input throws(Google.YouTube.Failure) in try await held.thumbnail(input.query, input.request) }),
                    resumable: rest.thumbnails.set.resumable
                )
            )
            return api
        }

        public static func served(_ api: Google.YouTube.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
            { request in await HTTP.answer(request, with: api) }
        }
    }
#endif
