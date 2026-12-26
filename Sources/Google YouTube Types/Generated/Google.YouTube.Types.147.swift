public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChannelToAffiliateProgramLinkDetails: Hashable, Sendable, JSON.Coded {
        @Named("merchantId")
        public var merchantId: Coder::Coder.Text<UInt64>?
        @Named("programStatus")
        public var programStatus: Google.YouTube.ChannelToAffiliateProgramLinkDetails.ProgramStatus?
        @Named("statusUpdateReason")
        public var statusUpdateReason: String?
        @Named("statusUpdateTime")
        public var statusUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            merchantId: Coder::Coder.Text<UInt64>? = nil,
            programStatus: Google.YouTube.ChannelToAffiliateProgramLinkDetails.ProgramStatus? = nil,
            statusUpdateReason: String? = nil,
            statusUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.merchantId = merchantId
            self.programStatus = programStatus
            self.statusUpdateReason = statusUpdateReason
            self.statusUpdateTime = statusUpdateTime
        }
    }
}

extension Google.YouTube.ChannelToAffiliateProgramLinkDetails.ProgramStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "affiliateProgramStatusUnspecified": .affiliateProgramStatusUnspecified
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .affiliateProgramStatusUnspecified: "affiliateProgramStatusUnspecified"
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.ChannelToAffiliateProgramLinkDetails {
    public enum ProgramStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case affiliateProgramStatusUnspecified
        case active
        case inactive
        case other(String)
    }
}
