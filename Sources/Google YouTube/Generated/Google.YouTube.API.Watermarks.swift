public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Google.YouTube.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watermarks: Watermarks.Interface, Sendable {
        public protocol Interface {
            var set: Google.YouTube.API.Watermarks.Set { get }
            var unset: Google.YouTube.API.Watermarks.Unset { get }
        }
    }
}

extension Google.YouTube.API.Watermarks: HTTP.Interface {}
