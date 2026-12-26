public import IETF_RFC_3986

extension Google.YouTube.Video {
    public static func address(of id: String) -> IETF.RFC.`3986`.URI {
        IETF.RFC.`3986`.URI(unchecked: "https://youtu.be/" + id)
    }

    public static func id(in address: IETF.RFC.`3986`.URI) -> String? {
        guard var host = address.host?.registeredNameValue?.lowercased() else { return nil }
        if host.hasPrefix("www.") { host.removeFirst(4) }
        let parts = address.path.segments.lazy.filter { !$0.isEmpty }
        switch host {
        case "youtu.be":
            return parts.first

        case "youtube.com", "m.youtube.com":
            return parts.first == "shorts" || parts.first == "live" ? parts.dropFirst().first : address.query?.first(for: "v")

        default:
            return nil
        }
    }
}
