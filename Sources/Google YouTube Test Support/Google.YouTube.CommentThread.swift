public import Cardinal
public import Google_YouTube

extension Google.YouTube.CommentThread {
    public static func invented(_ number: Cardinal, on video: String) -> Self {
        let id = "thread-\(number)"
        return Self(
            id: id,
            replies: .init(comments: [
                .init(
                    id: id + ".reply",
                    snippet: .init(
                        authorChannelId: .init(value: Google.YouTube.Channel.invented.id),
                        authorDisplayName: "Lantern",
                        parentId: id,
                        textOriginal: "Thanks"
                    )
                )
            ]),
            snippet: .init(
                channelId: Google.YouTube.Channel.invented.id,
                topLevelComment: .init(
                    id: id,
                    snippet: .init(
                        authorChannelId: .init(value: "UC-sam"),
                        authorDisplayName: "Sam",
                        likeCount: UInt32(clamping: Int(clamping: number)),
                        textOriginal: "Comment \(number)"
                    )
                ),
                videoId: video
            )
        )
    }
}
