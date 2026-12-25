public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Google.YouTube.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct I18nLanguages: I18nLanguages.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Google.YouTube.API.I18nLanguages.Request.GetQuery) async throws(Google.YouTube.Failure) -> Google.YouTube.I18nLanguageListResponse
        }
    }
}

extension Google.YouTube.API.I18nLanguages: HTTP.Interface {}

extension Google.YouTube.API.I18nLanguages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/i18nLanguages"
        HTTP.Query.form(Google.YouTube.API.I18nLanguages.Request.GetQuery.self)
    }
}

extension Google.YouTube.API.I18nLanguages {
    public enum Request {}
}

extension Google.YouTube.API.I18nLanguages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var part: [String]
        public var hl: String?

        public init(part: [String], hl: String? = nil) {
            self.part = part
            self.hl = hl
        }
    }
}
