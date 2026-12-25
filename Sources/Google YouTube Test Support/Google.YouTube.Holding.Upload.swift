public import Google_YouTube

extension Google.YouTube.Holding {
    struct Upload: Sendable {
        let details: Google.YouTube.API.Videos.Request.Create
        let size: Int
        var received: Int = 0
        var video: Google.YouTube.Video?
    }
}
