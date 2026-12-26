public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleYouTubeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChannelBanners: ChannelBanners.Interface, Sendable {
        public protocol Interface {
            var insert: GoogleYouTubeContracts.API.ChannelBanners.Insert { get }
        }
    }
}

extension GoogleYouTubeContracts.API.ChannelBanners: HTTP.Interface {}
