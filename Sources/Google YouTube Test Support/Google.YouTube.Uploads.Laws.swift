public import Google_YouTube
public import HTTP
public import HTTP_Router_Interface

extension Google.YouTube.Uploads {
    public enum Laws {}
}

extension Google.YouTube.Uploads.Laws {
    public static func answers<Head: HTTP.Answered>(
        _ operation: Head.Type,
        _ input: Head.Input,
        as implementation: Google.YouTube.Uploads
    ) async -> Bool
    where Head.Owner == Google.YouTube.Uploads, Head.Input: Copyable, Head.Output: Equatable & Copyable, Head.Failure: Equatable {
        await HTTP.Law.answers(operation, input, as: implementation)
    }
}
