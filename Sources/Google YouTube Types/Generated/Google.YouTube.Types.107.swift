public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.YouTube {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoStatus: Hashable, Sendable, JSON.Coded {
        @Named("containsSyntheticMedia")
        public var containsSyntheticMedia: Bool?
        public var embeddable: Bool?
        @Named("failureReason")
        public var failureReason: Google.YouTube.VideoStatus.FailureReason?
        public var license: Google.YouTube.VideoStatus.License?
        @Named("madeForKids")
        public var madeForKids: Bool?
        @Named("privacyStatus")
        public var privacyStatus: Google.YouTube.VideoStatus.PrivacyStatus?
        @Named("publicStatsViewable")
        public var publicStatsViewable: Bool?
        @Named("publishAt")
        public var publishAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("rejectionReason")
        public var rejectionReason: Google.YouTube.VideoStatus.RejectionReason?
        @Named("selfDeclaredMadeForKids")
        public var selfDeclaredMadeForKids: Bool?
        @Named("uploadStatus")
        public var uploadStatus: Google.YouTube.VideoStatus.UploadStatus?

        public init(
            containsSyntheticMedia: Bool? = nil,
            embeddable: Bool? = nil,
            failureReason: Google.YouTube.VideoStatus.FailureReason? = nil,
            license: Google.YouTube.VideoStatus.License? = nil,
            madeForKids: Bool? = nil,
            privacyStatus: Google.YouTube.VideoStatus.PrivacyStatus? = nil,
            publicStatsViewable: Bool? = nil,
            publishAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rejectionReason: Google.YouTube.VideoStatus.RejectionReason? = nil,
            selfDeclaredMadeForKids: Bool? = nil,
            uploadStatus: Google.YouTube.VideoStatus.UploadStatus? = nil
        ) {
            self.containsSyntheticMedia = containsSyntheticMedia
            self.embeddable = embeddable
            self.failureReason = failureReason
            self.license = license
            self.madeForKids = madeForKids
            self.privacyStatus = privacyStatus
            self.publicStatsViewable = publicStatsViewable
            self.publishAt = publishAt
            self.rejectionReason = rejectionReason
            self.selfDeclaredMadeForKids = selfDeclaredMadeForKids
            self.uploadStatus = uploadStatus
        }
    }
}

extension Google.YouTube.VideoStatus.FailureReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conversion": .conversion
            case "invalidFile": .invalidFile
            case "emptyFile": .emptyFile
            case "tooSmall": .tooSmall
            case "codec": .codec
            case "uploadAborted": .uploadAborted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversion: "conversion"
        case .invalidFile: "invalidFile"
        case .emptyFile: "emptyFile"
        case .tooSmall: "tooSmall"
        case .codec: "codec"
        case .uploadAborted: "uploadAborted"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoStatus.License {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "youtube": .youtube
            case "creativeCommon": .creativeCommon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .youtube: "youtube"
        case .creativeCommon: "creativeCommon"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoStatus.PrivacyStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "unlisted": .unlisted
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .unlisted: "unlisted"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoStatus.RejectionReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "copyright": .copyright
            case "inappropriate": .inappropriate
            case "duplicate": .duplicate
            case "termsOfUse": .termsOfUse
            case "uploaderAccountSuspended": .uploaderAccountSuspended
            case "length": .length
            case "claim": .claim
            case "uploaderAccountClosed": .uploaderAccountClosed
            case "trademark": .trademark
            case "legal": .legal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .copyright: "copyright"
        case .inappropriate: "inappropriate"
        case .duplicate: "duplicate"
        case .termsOfUse: "termsOfUse"
        case .uploaderAccountSuspended: "uploaderAccountSuspended"
        case .length: "length"
        case .claim: "claim"
        case .uploaderAccountClosed: "uploaderAccountClosed"
        case .trademark: "trademark"
        case .legal: "legal"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoStatus.UploadStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "uploaded": .uploaded
            case "processed": .processed
            case "failed": .failed
            case "rejected": .rejected
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uploaded: "uploaded"
        case .processed: "processed"
        case .failed: "failed"
        case .rejected: "rejected"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension Google.YouTube.VideoStatus {
    public enum FailureReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversion
        case invalidFile
        case emptyFile
        case tooSmall
        case codec
        case uploadAborted
        case other(String)
    }
}

extension Google.YouTube.VideoStatus {
    public enum License: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case youtube
        case creativeCommon
        case other(String)
    }
}

extension Google.YouTube.VideoStatus {
    public enum PrivacyStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case unlisted
        case `private`
        case other(String)
    }
}

extension Google.YouTube.VideoStatus {
    public enum RejectionReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case copyright
        case inappropriate
        case duplicate
        case termsOfUse
        case uploaderAccountSuspended
        case length
        case claim
        case uploaderAccountClosed
        case trademark
        case legal
        case other(String)
    }
}

extension Google.YouTube.VideoStatus {
    public enum UploadStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uploaded
        case processed
        case failed
        case rejected
        case deleted
        case other(String)
    }
}
