public import Operation
public import Operation_Walk

extension Google.YouTube.CommentThreadListResponse: Operation.Page {
    public var elements: [Google.YouTube.CommentThread] { items ?? [] }

    public func next(after query: Google.YouTube.API.CommentThreads.Request.ListQuery) -> Google.YouTube.API.CommentThreads.Request.ListQuery? {
        guard let nextPageToken, !nextPageToken.isEmpty else { return nil }
        var next = query
        next.pageToken = nextPageToken
        return next
    }
}
