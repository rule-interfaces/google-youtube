#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_YouTube
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import Testing

    private let video = Google.YouTube.Video(id: "dQw4w9WgXcQ")

    extension Allocations {
        @Test
        func `a video's address is its text, its parsed parts and its path`() {
            Self.record("Google.YouTube.Video.address", expected: 3) { Benchmark.consume(video.address) }
        }

        @Test
        func `a route is one box, and one list for its literal path`() {
            Self.record("Google.YouTube.Channels.Mine.route", expected: 2) { Benchmark.consume(Google.YouTube.Channels.Mine.route) }
            Self.record("Google.YouTube.Comments.List.route", expected: 2) { Benchmark.consume(Google.YouTube.Comments.List.route) }
            Self.record("Google.YouTube.Thumbnails.Set.route", expected: 2) { Benchmark.consume(Google.YouTube.Thumbnails.Set.route) }
            Self.record("Google.YouTube.Uploads.Send.route", expected: 1) { Benchmark.consume(Google.YouTube.Uploads.Send.route) }
            Self.record("Google.YouTube.Uploads.Start.route", expected: 2) { Benchmark.consume(Google.YouTube.Uploads.Start.route) }
            Self.record("Google.YouTube.Videos.Retrieve.route", expected: 2) { Benchmark.consume(Google.YouTube.Videos.Retrieve.route) }
            Self.record("Google.YouTube.Videos.Update.route", expected: 2) { Benchmark.consume(Google.YouTube.Videos.Update.route) }
        }
    }
#endif
