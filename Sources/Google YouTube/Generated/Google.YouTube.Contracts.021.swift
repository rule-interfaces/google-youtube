public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleYouTubeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watermarks: Watermarks.Interface, Sendable {
        public protocol Interface {
            var set: GoogleYouTubeContracts.API.Watermarks.Set { get }
            var unset: GoogleYouTubeContracts.API.Watermarks.Unset { get }
        }
    }
}

extension GoogleYouTubeContracts.API.Watermarks: HTTP.Interface {}
