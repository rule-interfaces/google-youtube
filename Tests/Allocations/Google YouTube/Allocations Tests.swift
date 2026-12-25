#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_YouTube
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import Testing

    private let video = "dQw4w9WgXcQ"

    extension Allocations {
        @Test
        func `a video's address is its text, its parsed parts and its path`() {
            Self.record("Google.YouTube.Video.address(of:)", expected: 3) { Benchmark.consume(Google.YouTube.Video.address(of: video)) }
        }

        @Test
        func `a route is one box, and one list for its literal path`() {
            Self.record("Google.YouTube.Uploads.Send.route", expected: 1) { Benchmark.consume(Google.YouTube.Uploads.Send.route) }
            Self.record("Google.YouTube.Uploads.Start.route", expected: 2) { Benchmark.consume(Google.YouTube.Uploads.Start.route) }
        }
    }
#endif
