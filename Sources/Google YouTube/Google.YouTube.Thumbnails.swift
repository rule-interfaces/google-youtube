public import Byte
public import HTTP
public import HTTP_Router_Interface
public import IETF_RFC_6750
public import Interface

extension Google.YouTube {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Thumbnails: Thumbnails.Interface, Sendable {
        public protocol Interface {
            func set(
                video: Google.YouTube.Video.ID,
                bytes: [Byte],
                type: String,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Google.YouTube.Failure) -> Google.YouTube.List<Google.YouTube.Thumbnail.Details>
        }
    }
}

extension Google.YouTube.Thumbnails: HTTP.Interface {}

extension Google.YouTube.Thumbnails {
    public static var largest: Int { 50 * 1_048_576 }
}
