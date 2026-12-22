public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Google.YouTube.Channels.Mine: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/channels"
        HTTP.Query.Pair("part", "snippet")
        HTTP.Query.Pair("mine", "true")
        HTTP.Bearer()
    }
}
