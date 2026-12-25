import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Google.YouTube.API.Watermarks {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unset: Unset.Interface, Sendable {
        public protocol Interface {
            func create(_ query: Google.YouTube.API.Watermarks.Unset.Request.CreateQuery) async throws(Google.YouTube.Failure)
        }
    }
}

extension Google.YouTube.API.Watermarks.Unset: HTTP.Interface {}

extension Google.YouTube.API.Watermarks.Unset.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "youtube/v3/watermarks/unset"
        HTTP.Query.form(Google.YouTube.API.Watermarks.Unset.Request.CreateQuery.self)
    }
}

extension Google.YouTube.API.Watermarks.Unset {
    public enum Request {}
}

extension Google.YouTube.API.Watermarks.Unset.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("channelId")
        public var channelId: String
        @Named("onBehalfOfContentOwner")
        public var onBehalfOfContentOwner: String?

        public init(channelId: String, onBehalfOfContentOwner: String? = nil) {
            self.channelId = channelId
            self.onBehalfOfContentOwner = onBehalfOfContentOwner
        }
    }
}
