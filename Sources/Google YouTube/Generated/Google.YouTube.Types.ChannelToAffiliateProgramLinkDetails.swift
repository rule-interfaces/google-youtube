import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelToAffiliateProgramLinkDetails: Hashable, Sendable, JSON.Coded {
        @Named("programStatus")
        public var programStatus: Google.YouTube.ChannelToAffiliateProgramLinkDetails.ProgramStatus?
        @Named("statusUpdateTime")
        public var statusUpdateTime: String?
        @Named("statusUpdateReason")
        public var statusUpdateReason: String?
        @Named("merchantId")
        public var merchantId: String?

        public init(
            programStatus: Google.YouTube.ChannelToAffiliateProgramLinkDetails.ProgramStatus? = nil,
            statusUpdateTime: String? = nil,
            statusUpdateReason: String? = nil,
            merchantId: String? = nil
        ) {
            self.programStatus = programStatus
            self.statusUpdateTime = statusUpdateTime
            self.statusUpdateReason = statusUpdateReason
            self.merchantId = merchantId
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
