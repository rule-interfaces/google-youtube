public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Google.YouTube.Thumbnails.Set: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/thumbnails/set"
        Google.YouTube.query("uploadType", "media")
        HTTP.Query.Field<Google.YouTube.Video.ID>("videoId")
        Google.YouTube.Upload.Bytes()
        HTTP.Header.Field<HTTP.Router.Request, String>(.contentType)
        HTTP.Bearer()
    }
}
