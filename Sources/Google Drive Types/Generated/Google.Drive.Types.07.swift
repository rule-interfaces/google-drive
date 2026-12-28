public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Approval: Hashable, Sendable, JSON.Coded {
        @Named("approvalId")
        public var approvalId: String?
        @Named("approvedRevisionId")
        public var approvedRevisionId: String?
        @Named("completeTime")
        public var completeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dueTime")
        public var dueTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("fileContentChangeBehavior")
        public var fileContentChangeBehavior: Google.Drive.Approval.FileContentChangeBehavior?
        public var initiator: Google.Drive.User?
        public var kind: String?
        @Named("modifyTime")
        public var modifyTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("reviewerResponses")
        public var reviewerResponses: [Google.Drive.ReviewerResponse]?
        public var status: Google.Drive.Approval.Status?
        @Named("targetFileId")
        public var targetFileId: String?

        public init(
            approvalId: String? = nil,
            approvedRevisionId: String? = nil,
            completeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dueTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fileContentChangeBehavior: Google.Drive.Approval.FileContentChangeBehavior? = nil,
            initiator: Google.Drive.User? = nil,
            kind: String? = nil,
            modifyTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reviewerResponses: [Google.Drive.ReviewerResponse]? = nil,
            status: Google.Drive.Approval.Status? = nil,
            targetFileId: String? = nil
        ) {
            self.approvalId = approvalId
            self.approvedRevisionId = approvedRevisionId
            self.completeTime = completeTime
            self.createTime = createTime
            self.dueTime = dueTime
            self.fileContentChangeBehavior = fileContentChangeBehavior
            self.initiator = initiator
            self.kind = kind
            self.modifyTime = modifyTime
            self.reviewerResponses = reviewerResponses
            self.status = status
            self.targetFileId = targetFileId
        }
    }
}

extension Google.Drive.Approval.FileContentChangeBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FILE_CONTENT_CHANGE_BEHAVIOR_UNSPECIFIED": .fileContentChangeBehaviorUnspecified
            case "RESET_APPROVAL": .resetApproval
            case "NO_APPROVAL_ACTION": .noApprovalAction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fileContentChangeBehaviorUnspecified: "FILE_CONTENT_CHANGE_BEHAVIOR_UNSPECIFIED"
        case .resetApproval: "RESET_APPROVAL"
        case .noApprovalAction: "NO_APPROVAL_ACTION"
        case .other(let value): value
        }
    }
}

extension Google.Drive.Approval.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATUS_UNSPECIFIED": .statusUnspecified
            case "IN_PROGRESS": .inProgress
            case "APPROVED": .approved
            case "CANCELLED": .cancelled
            case "DECLINED": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .statusUnspecified: "STATUS_UNSPECIFIED"
        case .inProgress: "IN_PROGRESS"
        case .approved: "APPROVED"
        case .cancelled: "CANCELLED"
        case .declined: "DECLINED"
        case .other(let value): value
        }
    }
}

extension Google.Drive.Approval {
    public enum FileContentChangeBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fileContentChangeBehaviorUnspecified
        case resetApproval
        case noApprovalAction
        case other(String)
    }
}

extension Google.Drive.Approval {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case statusUnspecified
        case inProgress
        case approved
        case cancelled
        case declined
        case other(String)
    }
}
