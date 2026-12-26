public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleYouTubeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LiveChat: LiveChat.Interface, Sendable {
        public protocol Interface {
            var bans: GoogleYouTubeContracts.API.LiveChat.Bans { get }
            var messages: GoogleYouTubeContracts.API.LiveChat.Messages { get }
            var moderators: GoogleYouTubeContracts.API.LiveChat.Moderators { get }
        }
    }
}

extension GoogleYouTubeContracts.API.LiveChat: HTTP.Interface {}
