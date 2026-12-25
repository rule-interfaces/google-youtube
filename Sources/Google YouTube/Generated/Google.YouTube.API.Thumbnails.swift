public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Google.YouTube.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Thumbnails: Thumbnails.Interface, Sendable {
        public protocol Interface {
            var set: Google.YouTube.API.Thumbnails.Set { get }
        }
    }
}

extension Google.YouTube.API.Thumbnails: HTTP.Interface {}
