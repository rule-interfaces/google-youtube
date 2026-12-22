#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Google_YouTube
    import Google_YouTube_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Testing

    private let response = IETF.RFC.`9110`.Message.Response<[Byte]>(status: .`continue`)

    private let streamed = IETF.RFC.`9110`.Message.Response<HTTP.Client.Body>(status: .`continue`)

    private let client = HTTP.Client(send: { _ in response }, streaming: HTTP.Client.Streaming(send: { _ in streamed }))

    extension Allocations {
        @Test
        func `a prepared client is its two sends`() {
            Self.record("Google.YouTube.client(over:)", expected: 2) { Benchmark.consume(Google.YouTube.client(over: client)) }
        }
    }
#endif
