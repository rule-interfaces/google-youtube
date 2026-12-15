import Coder
public import Google_Identity
import HTTP
import HTTP_Router
public import IETF_RFC_3986
import Map

extension Google {
    public enum YouTube {}
}

extension Google.YouTube {
    static func query(
        _ name: String,
        _ value: String
    ) -> Map<String, Void, HTTP.Router.Error>.Coder<HTTP.Query.Field<String>> {
        HTTP.Query.Field<String>(name).map(
            to: { (text: consuming String) throws(HTTP.Router.Error) in
                guard text == value else { throw .mismatch }
            },
            from: { (_: borrowing Void) throws(HTTP.Router.Error) -> String in value }
        )
    }

    public static func origin(serving reference: String) -> IETF.RFC.`3986`.URI {
        reference == "/token" || reference.hasPrefix("/token?") ? oauth : data
    }

    static var oauth: IETF.RFC.`3986`.URI { IETF.RFC.`3986`.URI(unchecked: "https://oauth2.googleapis.com") }

    static var data: IETF.RFC.`3986`.URI { IETF.RFC.`3986`.URI(unchecked: "https://www.googleapis.com") }
}

extension Google.YouTube {
    public static var scope: String { "https://www.googleapis.com/auth/youtube.force-ssl" }

    public static func consent(
        _ credential: Google.Identity.Credential,
        redirect: IETF.RFC.`3986`.URI,
        state: String
    ) -> Google.Identity.Consent {
        Google.Identity.Consent(credential, redirect: redirect, state: state, scope: scope, access: .offline, prompt: .consent)
    }
}
