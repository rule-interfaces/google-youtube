public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Google.YouTube.Comments.List: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "youtube/v3/commentThreads"
        HTTP.Query.Pair("part", "snippet,replies")
        HTTP.Query.Pair("order", "relevance")
        HTTP.Query.Pair("textFormat", "plainText")
        HTTP.Query.form(Google.YouTube.Comment.Query.self)
    }
}
