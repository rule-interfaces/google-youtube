import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyLinkSnippet: Hashable, Sendable, JSON.Coded {
        @Named("channelToStoreLink")
        public var channelToStoreLink: Google.YouTube.ChannelToStoreLinkDetails?
        public var type: Google.YouTube.ThirdPartyLinkSnippet.TypeValue?
        @Named("channelToAffiliateProgramLink")
        public var channelToAffiliateProgramLink: Google.YouTube.ChannelToAffiliateProgramLinkDetails?

        public init(
            channelToStoreLink: Google.YouTube.ChannelToStoreLinkDetails? = nil,
            type: Google.YouTube.ThirdPartyLinkSnippet.TypeValue? = nil,
            channelToAffiliateProgramLink: Google.YouTube.ChannelToAffiliateProgramLinkDetails? = nil
        ) {
            self.channelToStoreLink = channelToStoreLink
            self.type = type
            self.channelToAffiliateProgramLink = channelToAffiliateProgramLink
        }
    }
}

extension Google.YouTube.ThirdPartyLinkSnippet {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case linkUnspecified
        case channelToStoreLink
        case channelToAffiliateProgramLink
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "linkUnspecified": .linkUnspecified
                case "channelToStoreLink": .channelToStoreLink
                case "channelToAffiliateProgramLink": .channelToAffiliateProgramLink
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .linkUnspecified: "linkUnspecified"
            case .channelToStoreLink: "channelToStoreLink"
            case .channelToAffiliateProgramLink: "channelToAffiliateProgramLink"
            case .other(let value): value
            }
        }
    }
}
