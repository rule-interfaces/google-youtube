import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelToAffiliateProgramLinkDetails: Hashable, Sendable, JSON.Coded {
        @Named("merchantId")
        public var merchantId: String?
        @Named("programStatus")
        public var programStatus: Google.YouTube.ChannelToAffiliateProgramLinkDetails.ProgramStatus?
        @Named("statusUpdateReason")
        public var statusUpdateReason: String?
        @Named("statusUpdateTime")
        public var statusUpdateTime: String?

        public init(
            merchantId: String? = nil,
            programStatus: Google.YouTube.ChannelToAffiliateProgramLinkDetails.ProgramStatus? = nil,
            statusUpdateReason: String? = nil,
            statusUpdateTime: String? = nil
        ) {
            self.merchantId = merchantId
            self.programStatus = programStatus
            self.statusUpdateReason = statusUpdateReason
            self.statusUpdateTime = statusUpdateTime
        }
    }
}

extension Google.YouTube.ChannelToAffiliateProgramLinkDetails {
    public enum ProgramStatus: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case affiliateProgramStatusUnspecified
        case active
        case inactive
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "affiliateProgramStatusUnspecified": .affiliateProgramStatusUnspecified
                case "active": .active
                case "inactive": .inactive
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .affiliateProgramStatusUnspecified: "affiliateProgramStatusUnspecified"
            case .active: "active"
            case .inactive: "inactive"
            case .other(let value): value
            }
        }
    }
}
