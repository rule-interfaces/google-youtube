public import Google_YouTube

extension Google.YouTube {
    public actor Holding {
        nonisolated public let channel: Google.YouTube.Channel
        nonisolated public let refresh: String
        public internal(set) var videos: [Google.YouTube.Video]
        var threads: [Google.YouTube.CommentThread]
        var uploads: [Upload] = []
        public internal(set) var thumbnails: [String: [Byte]] = [:]
        public private(set) var custom: Bool

        public init(
            channel: Google.YouTube.Channel = .invented,
            refresh: String = "refresh-invented",
            videos: [Google.YouTube.Video] = [],
            threads: [Google.YouTube.CommentThread] = [],
            custom: Bool = true
        ) {
            self.custom = custom
            self.channel = channel
            self.refresh = refresh
            self.videos = videos
            self.threads = threads
        }
    }
}

extension Google.YouTube.Holding {
    public static var access: String { "access-invented" }

    static func address(_ number: Int) -> IETF.RFC.`3986`.URI {
        IETF.RFC.`3986`.URI(unchecked: "https://www.googleapis.com/upload/youtube/v3/videos?uploadType=resumable&upload_id=\(number)")
    }

    nonisolated func authorized(_ access: IETF.RFC.`6750`.Bearer) throws(Google.YouTube.Failure) {
        guard access.token == Self.access else {
            throw .refused(Google.YouTube.Error(reason: "authError", message: "Invalid Credentials"), .unauthorized)
        }
    }
}

extension Google.YouTube.Holding {
    func videos(_ query: Google.YouTube.API.Videos.Request.ListQuery) -> Google.YouTube.VideoListResponse {
        let ids = Set(query.id ?? [])
        return .init(items: videos.filter { video in video.id.map(ids.contains) ?? false })
    }

    func replace(_ request: Google.YouTube.API.Videos.Request.Replace) throws(Google.YouTube.Failure) -> Google.YouTube.Video {
        guard let index = videos.firstIndex(where: { $0.id == request.id }) else {
            throw .refused(Google.YouTube.Error(reason: "videoNotFound", message: "The video was not found."), .notFound)
        }
        var status = videos[index].status ?? .init()
        status.privacyStatus = request.status?.privacyStatus ?? status.privacyStatus
        status.selfDeclaredMadeForKids = request.status?.selfDeclaredMadeForKids ?? status.selfDeclaredMadeForKids
        status.embeddable = request.status?.embeddable ?? status.embeddable
        videos[index].status = status
        return videos[index]
    }
}

extension Google.YouTube.Holding {
    func start(_ input: Google.YouTube.Uploads.Start.Input) throws(Google.YouTube.Failure) -> Google.YouTube.Upload {
        try authorized(input.access)
        uploads.append(.init(details: input.video, size: input.size))
        return Google.YouTube.Upload(address: Self.address(uploads.count))
    }

    func send(_ input: Google.YouTube.Uploads.Send.Input) throws(Google.YouTube.Failure) -> Google.YouTube.Upload.Progress {
        guard let index = uploads.indices.first(where: { Self.address($0 + 1) == input.upload.address }) else {
            throw .refused(Google.YouTube.Error(reason: "notFound", message: "No such upload."), .notFound)
        }
        var upload = uploads[index]
        if let video = upload.video { return .done(video) }
        switch input.range {
        case .status:
            return .received(upload.received)

        case .bytes(let first, let last, let size):
            guard size == upload.size, first == upload.received, first <= last, last < size, (first...last).count == input.bytes.count else {
                throw .refused(Google.YouTube.Error(reason: "badContent", message: "The range does not follow the bytes held."), .badRequest)
            }
            upload.received = last + 1
        }
        if upload.received == upload.size {
            let video = Google.YouTube.Video(
                id: "video-\(index + 1)",
                snippet: upload.details.snippet,
                status: .init(privacyStatus: upload.details.status?.privacyStatus, uploadStatus: .uploaded)
            )
            upload.video = video
            videos.append(video)
        }
        uploads[index] = upload
        return upload.video.map(Google.YouTube.Upload.Progress.done) ?? .received(upload.received)
    }
}

extension Google.YouTube.Holding {
    func page(_ query: Google.YouTube.API.CommentThreads.Request.ListQuery) -> Google.YouTube.CommentThreadListResponse {
        let start = query.pageToken.flatMap(Int.init) ?? 0
        let count = query.maxResults.map(Int.init(clamping:)) ?? 20
        let rest = threads.filter { $0.snippet?.videoId == query.videoId }.dropFirst(start)
        return .init(items: Array(rest.prefix(count)), nextPageToken: rest.count > count ? "\(start + count)" : nil)
    }
}

extension Google.YouTube.Holding {
    func thumbnail(
        _ query: Google.YouTube.API.Thumbnails.Set.Upload.Request.CreateQuery,
        _ bytes: [Byte]
    ) throws(Google.YouTube.Failure) -> Google.YouTube.ThumbnailSetResponse {
        guard custom else {
            throw .refused(
                Google.YouTube.Error(reason: "forbidden", message: "The authenticated user doesn't have permissions for uploading and setting custom thumbnails for the current video."),
                .forbidden
            )
        }
        guard videos.contains(where: { $0.id == query.videoId }) else {
            throw .refused(Google.YouTube.Error(reason: "videoNotFound", message: "The video was not found."), .notFound)
        }
        guard bytes.count >= 4 else {
            throw .refused(Google.YouTube.Error(reason: "invalidImage", message: "The provided image content is invalid."), .badRequest)
        }
        thumbnails[query.videoId] = bytes
        let url = "https://i.ytimg.com/vi/\(query.videoId)/default.jpg"
        return .init(items: [.init(default: .init(height: 90, url: url, width: 120))])
    }
}

extension Google.YouTube.Holding {
    public func forbid() {
        custom = false
    }
}
