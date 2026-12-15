public import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110

extension Google.YouTube.Upload {
    @frozen public struct Bytes: Sendable, Hashable {
        public init() {}
    }
}

extension Google.YouTube.Upload.Bytes: Coding {
    public typealias Input = HTTP.Router.Request

    public typealias Output = [Byte]

    public typealias Buffer = HTTP.Router.Request

    public typealias Failure = HTTP.Router.Error

    @Coder.Builder<HTTP.Router.Request, HTTP.Router.Request>
    public var body: some HTTP.Router.`Protocol`<[Byte]> {
        HTTP.Body.Bytes()
    }
}
