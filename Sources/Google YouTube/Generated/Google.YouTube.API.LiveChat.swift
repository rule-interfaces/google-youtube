public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Google.YouTube.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LiveChat: LiveChat.Interface, Sendable {
        public protocol Interface {
            var moderators: Google.YouTube.API.LiveChat.Moderators { get }
            var messages: Google.YouTube.API.LiveChat.Messages { get }
            var bans: Google.YouTube.API.LiveChat.Bans { get }
        }
    }
}

extension Google.YouTube.API.LiveChat: HTTP.Interface {}
