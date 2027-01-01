import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyLinkSnippet: Hashable, Sendable, JSON.Coded {
        @Named("channelToAffiliateProgramLink")
        public var channelToAffiliateProgramLink: Google.YouTube.ChannelToAffiliateProgramLinkDetails?
        @Named("channelToStoreLink")
        public var channelToStoreLink: Google.YouTube.ChannelToStoreLinkDetails?
        public var type: Google.YouTube.ThirdPartyLinkSnippet.TypeValue?

        public init(
            channelToAffiliateProgramLink: Google.YouTube.ChannelToAffiliateProgramLinkDetails? = nil,
            channelToStoreLink: Google.YouTube.ChannelToStoreLinkDetails? = nil,
            type: Google.YouTube.ThirdPartyLinkSnippet.TypeValue? = nil
        ) {
            self.channelToAffiliateProgramLink = channelToAffiliateProgramLink
            self.channelToStoreLink = channelToStoreLink
            self.type = type
        }
    }
}

extension Google.YouTube.ThirdPartyLinkSnippet.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "linkUnspecified": .linkUnspecified
            case "channelToStoreLink": .channelToStoreLink
            case "channelToAffiliateProgramLink": .channelToAffiliateProgramLink
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .linkUnspecified: "linkUnspecified"
        case .channelToStoreLink: "channelToStoreLink"
        case .channelToAffiliateProgramLink: "channelToAffiliateProgramLink"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ThirdPartyLinkSnippet {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linkUnspecified
        case channelToStoreLink
        case channelToAffiliateProgramLink
        case other(String)
    }
}
