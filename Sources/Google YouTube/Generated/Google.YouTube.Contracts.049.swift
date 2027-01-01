import Coder_Macros
public import Form
public import Form_Macros
public import Google_YouTube_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleYouTubeContracts.API.LiveChat.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            func get(_ query: GoogleYouTubeContracts.API.LiveChat.Messages.Stream.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.LiveChatMessageListResponse
        }
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Messages.Stream: HTTP.Interface {}

extension GoogleYouTubeContracts.API.LiveChat.Messages.Stream.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/liveChat/messages/stream"
        HTTP.Query.form(GoogleYouTubeContracts.API.LiveChat.Messages.Stream.Request.GetQuery.self)
    }
}

extension GoogleYouTubeContracts.API.LiveChat.Messages.Stream {
    public enum Request {}
}

extension GoogleYouTubeContracts.API.LiveChat.Messages.Stream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var hl: String?
        @Named("liveChatId")
        public var liveChatId: String?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        public var part: [String]?
        @Named("profileImageSize")
        public var profileImageSize: UInt32?
        public var fields: String?

        public init(hl: String? = nil, liveChatId: String? = nil, maxResults: UInt32? = nil, pageToken: String? = nil, part: [String]? = nil, profileImageSize: UInt32? = nil, fields: String? = nil) {
            self.hl = hl
            self.liveChatId = liveChatId
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.part = part
            self.profileImageSize = profileImageSize
            self.fields = fields
        }
    }
}
