public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Google.YouTube.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChannelBanners: ChannelBanners.Interface, Sendable {
        public protocol Interface {
            var insert: Google.YouTube.API.ChannelBanners.Insert { get }
        }
    }
}

extension Google.YouTube.API.ChannelBanners: HTTP.Interface {}
