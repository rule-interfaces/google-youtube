public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110

extension Google.YouTube.Uploads.Start: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "upload/youtube/v3/videos"
        HTTP.Query.Pair("uploadType", "resumable")
        HTTP.Query.Pair("part", "snippet,status")
        HTTP.Body.json(Google.YouTube.API.Videos.Request.Create.self)
        HTTP.Header.Field<HTTP.Router.Request, Int>(Google.YouTube.Upload.length)
        HTTP.Header.Field<HTTP.Router.Request, String>(Google.YouTube.Upload.type)
        HTTP.Bearer()
    }
}
