public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleYouTubeContracts.API.Resumable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watermarks: Watermarks.Interface, Sendable {
        public protocol Interface {
            var set: GoogleYouTubeContracts.API.Resumable.Watermarks.Set { get }
        }
    }
}

extension GoogleYouTubeContracts.API.Resumable.Watermarks: HTTP.Interface {}
