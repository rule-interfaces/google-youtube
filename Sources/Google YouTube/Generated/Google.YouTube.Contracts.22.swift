import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Google.YouTube.API.LiveChat.Messages {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.LiveChat.Messages.Stream.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatMessageListResponse
        }
    }
}

extension Google.YouTube.API.LiveChat.Messages.Stream: HTTP.Interface {}

extension Google.YouTube.API.LiveChat.Messages.Stream.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/liveChat/messages/stream"
        HTTP.Query.form(Google.YouTube.API.LiveChat.Messages.Stream.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.LiveChat.Messages.Stream {
    public enum Request {}
}

extension Google.YouTube.API.LiveChat.Messages.Stream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var hl: String?
        @Named("liveChatId")
        public var liveChatId: String?
        @Named("maxResults")
        public var maxResults: Int64?
        @Named("pageToken")
        public var pageToken: String?
        public var part: [String]?
        @Named("profileImageSize")
        public var profileImageSize: Int64?

        public init(hl: String? = nil, liveChatId: String? = nil, maxResults: Int64? = nil, pageToken: String? = nil, part: [String]? = nil, profileImageSize: Int64? = nil) {
            self.hl = hl
            self.liveChatId = liveChatId
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.part = part
            self.profileImageSize = profileImageSize
        }
    }
}
