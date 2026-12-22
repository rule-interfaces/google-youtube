public import Google_Identity
public import IETF_RFC_3986

extension Google {
    public enum YouTube {}
}

extension Google.YouTube {
    public static func origin(serving reference: String) -> IETF.RFC.`3986`.URI {
        reference == "/token" || reference.hasPrefix("/token?") ? oauth : data
    }

    static let oauth = IETF.RFC.`3986`.URI(unchecked: "https://oauth2.googleapis.com")

    static let data = IETF.RFC.`3986`.URI(unchecked: "https://www.googleapis.com")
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
