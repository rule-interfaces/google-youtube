public import Cardinal
public import Google_YouTube

extension Google.YouTube.CommentThread {
    public static func invented(_ number: Cardinal, on video: String) -> Self {
        let id = "thread-\(number)"
        return Self(
            id: id,
            replies: .init(comments: [
                .init(
                    snippet: .init(
                        textOriginal: "Thanks",
                        authorChannelId: .init(value: Google.YouTube.Channel.invented.id),
                        authorDisplayName: "Lantern",
                        parentId: id
                    ),
                    id: id + ".reply"
                )
            ]),
            snippet: .init(
                channelId: Google.YouTube.Channel.invented.id,
                topLevelComment: .init(
                    snippet: .init(
                        textOriginal: "Comment \(number)",
                        likeCount: Int64(clamping: Int(clamping: number)),
                        authorChannelId: .init(value: "UC-sam"),
                        authorDisplayName: "Sam"
                    ),
                    id: id
                ),
                videoId: video
            )
        )
    }
}
