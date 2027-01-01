public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleYouTubeContracts.API.Resumable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Thumbnails: Thumbnails.Interface, Sendable {
        public protocol Interface {
            var set: GoogleYouTubeContracts.API.Resumable.Thumbnails.Set { get }
        }
    }
}

extension GoogleYouTubeContracts.API.Resumable.Thumbnails: HTTP.Interface {}
