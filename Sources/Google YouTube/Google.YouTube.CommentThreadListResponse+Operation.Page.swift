public import Operation
public import Operation_Walk

extension Google.YouTube.CommentThreadListResponse: Operation.Page {
    public var elements: [Google.YouTube.CommentThread] { items ?? [] }

    public func next(after query: Google.YouTube.API.CommentThreads.Request.GetQuery) -> Google.YouTube.API.CommentThreads.Request.GetQuery? {
        guard let nextPageToken, !nextPageToken.isEmpty else { return nil }
        var next = query
        next.pageToken = nextPageToken
        return next
    }
}
