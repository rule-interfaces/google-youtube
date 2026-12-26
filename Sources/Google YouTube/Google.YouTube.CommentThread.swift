extension Google.YouTube.CommentThread {
    public var comments: [Google.YouTube.Comment] {
        let top = snippet?.topLevelComment
        return ((top.map { [$0] } ?? []) + (replies?.comments ?? [])).filter { !($0.snippet?.textOriginal ?? "").isEmpty }
    }

    public func channel(of comment: Google.YouTube.Comment) -> Google.YouTube.Comment.Channel {
        guard let owner = snippet?.channelId, comment.snippet?.authorChannelId?.value == owner else { return .other }
        return .owner
    }
}
