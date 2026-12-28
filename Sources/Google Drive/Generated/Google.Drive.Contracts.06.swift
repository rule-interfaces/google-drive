public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Drive_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleDriveContracts.API.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Approvals: Approvals.Interface, Sendable {
        public protocol Interface {
            func approve(
                fileId: String,
                approvalId: String,
                _ query: GoogleDriveContracts.API.Files.Approvals.Request.ApproveQuery,
                _ request: GoogleDriveContracts.API.Files.Approvals.Request.Approve
            ) async throws(Google.Drive.Failure) -> Google.Drive.Approval
            func cancel(
                fileId: String,
                approvalId: String,
                _ query: GoogleDriveContracts.API.Files.Approvals.Request.CancelQuery,
                _ request: GoogleDriveContracts.API.Files.Approvals.Request.Cancel
            ) async throws(Google.Drive.Failure) -> Google.Drive.Approval
            func comment(
                fileId: String,
                approvalId: String,
                _ query: GoogleDriveContracts.API.Files.Approvals.Request.CommentQuery,
                _ request: GoogleDriveContracts.API.Files.Approvals.Request.Comment
            ) async throws(Google.Drive.Failure) -> Google.Drive.Approval
            func decline(
                fileId: String,
                approvalId: String,
                _ query: GoogleDriveContracts.API.Files.Approvals.Request.DeclineQuery,
                _ request: GoogleDriveContracts.API.Files.Approvals.Request.Decline
            ) async throws(Google.Drive.Failure) -> Google.Drive.Approval
            func reassign(
                fileId: String,
                approvalId: String,
                _ query: GoogleDriveContracts.API.Files.Approvals.Request.ReassignQuery,
                _ request: GoogleDriveContracts.API.Files.Approvals.Request.Reassign
            ) async throws(Google.Drive.Failure) -> Google.Drive.Approval
            func get(fileId: String, approvalId: String, _ query: GoogleDriveContracts.API.Files.Approvals.Request.GetQuery) async throws(Google.Drive.Failure) -> Google.Drive.Approval
            func list(fileId: String, _ query: GoogleDriveContracts.API.Files.Approvals.Request.ListQuery) async throws(Google.Drive.Failure) -> Google.Drive.ApprovalList
            func start(
                fileId: String,
                _ query: GoogleDriveContracts.API.Files.Approvals.Request.StartQuery,
                _ request: GoogleDriveContracts.API.Files.Approvals.Request.Start
            ) async throws(Google.Drive.Failure) -> Google.Drive.Approval
        }
    }
}

extension GoogleDriveContracts.API.Files.Approvals: HTTP.Interface {}

extension GoogleDriveContracts.API.Files.Approvals.Approve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/files"
        \.fileId
        "approvals"
        HTTP.Segment.Value<String>(ending: ":approve")
        HTTP.Query.form(GoogleDriveContracts.API.Files.Approvals.Request.ApproveQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Approvals.Request.Approve.self)
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/files"
        \.fileId
        "approvals"
        HTTP.Segment.Value<String>(ending: ":cancel")
        HTTP.Query.form(GoogleDriveContracts.API.Files.Approvals.Request.CancelQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Approvals.Request.Cancel.self)
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Comment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/files"
        \.fileId
        "approvals"
        HTTP.Segment.Value<String>(ending: ":comment")
        HTTP.Query.form(GoogleDriveContracts.API.Files.Approvals.Request.CommentQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Approvals.Request.Comment.self)
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Decline: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/files"
        \.fileId
        "approvals"
        HTTP.Segment.Value<String>(ending: ":decline")
        HTTP.Query.form(GoogleDriveContracts.API.Files.Approvals.Request.DeclineQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Approvals.Request.Decline.self)
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files"
        \.fileId
        "approvals"
        \.approvalId
        HTTP.Query.form(GoogleDriveContracts.API.Files.Approvals.Request.GetQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Approvals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files"
        \.fileId
        "approvals"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Approvals.Request.ListQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Reassign: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/files"
        \.fileId
        "approvals"
        HTTP.Segment.Value<String>(ending: ":reassign")
        HTTP.Query.form(GoogleDriveContracts.API.Files.Approvals.Request.ReassignQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Approvals.Request.Reassign.self)
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Start: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/files"
        \.fileId
        "approvals:start"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Approvals.Request.StartQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Approvals.Request.Start.self)
    }
}

extension GoogleDriveContracts.API.Files.Approvals {
    public enum Request {}
}

extension GoogleDriveContracts.API.Files.Approvals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ApproveQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Approve: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CancelQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CommentQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comment: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeclineQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Decline: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReassignQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reassign: Hashable, Sendable, JSON.Coded {
        @Named("addReviewers")
        public var addReviewers: [Google.Drive.AddReviewer]?
        public var message: String?
        @Named("replaceReviewers")
        public var replaceReviewers: [Google.Drive.ReplaceReviewer]?

        public init(addReviewers: [Google.Drive.AddReviewer]? = nil, message: String? = nil, replaceReviewers: [Google.Drive.ReplaceReviewer]? = nil) {
            self.addReviewers = addReviewers
            self.message = message
            self.replaceReviewers = replaceReviewers
        }
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StartQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Start: Hashable, Sendable, JSON.Coded {
        @Named("reviewerEmails")
        public var reviewerEmails: [String]
        @Named("dueTime")
        public var dueTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("fileContentChangeBehavior")
        public var fileContentChangeBehavior: GoogleDriveContracts.API.Files.Approvals.Request.Start.FileContentChangeBehavior?
        @Named("lockFile")
        public var lockFile: Bool?
        public var message: String?

        public init(
            reviewerEmails: [String],
            dueTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fileContentChangeBehavior: GoogleDriveContracts.API.Files.Approvals.Request.Start.FileContentChangeBehavior? = nil,
            lockFile: Bool? = nil,
            message: String? = nil
        ) {
            self.reviewerEmails = reviewerEmails
            self.dueTime = dueTime
            self.fileContentChangeBehavior = fileContentChangeBehavior
            self.lockFile = lockFile
            self.message = message
        }
    }
}

extension GoogleDriveContracts.API.Files.Approvals.Request.Start.FileContentChangeBehavior {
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

extension GoogleDriveContracts.API.Files.Approvals.Request.Start {
    public enum FileContentChangeBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fileContentChangeBehaviorUnspecified
        case resetApproval
        case noApprovalAction
        case other(String)
    }
}
