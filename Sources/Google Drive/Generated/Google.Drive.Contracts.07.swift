public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Drive_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleDriveContracts.API.Files.Comments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Replies: Replies.Interface, Sendable {
        public protocol Interface {
            func list(fileId: String, commentId: String, _ query: GoogleDriveContracts.API.Files.Comments.Replies.Request.ListQuery) async throws(Google.Drive.Failure) -> Google.Drive.ReplyList
            func create(
                fileId: String,
                commentId: String,
                _ query: GoogleDriveContracts.API.Files.Comments.Replies.Request.CreateQuery,
                _ request: GoogleDriveContracts.API.Files.Comments.Replies.Request.Create
            ) async throws(Google.Drive.Failure) -> Google.Drive.Reply
            func get(
                fileId: String,
                commentId: String,
                replyId: String,
                _ query: GoogleDriveContracts.API.Files.Comments.Replies.Request.GetQuery
            ) async throws(Google.Drive.Failure) -> Google.Drive.Reply
            func update(
                fileId: String,
                commentId: String,
                replyId: String,
                _ query: GoogleDriveContracts.API.Files.Comments.Replies.Request.UpdateQuery,
                _ request: GoogleDriveContracts.API.Files.Comments.Replies.Request.Update
            ) async throws(Google.Drive.Failure) -> Google.Drive.Reply
            func delete(fileId: String, commentId: String, replyId: String) async throws(Google.Drive.Failure)
        }
    }
}

extension GoogleDriveContracts.API.Files.Comments.Replies: HTTP.Interface {}

extension GoogleDriveContracts.API.Files.Comments.Replies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files"
        \.fileId
        "comments"
        \.commentId
        "replies"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Comments.Replies.Request.ListQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Comments.Replies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/files"
        \.fileId
        "comments"
        \.commentId
        "replies"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Comments.Replies.Request.CreateQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Comments.Replies.Request.Create.self)
    }
}

extension GoogleDriveContracts.API.Files.Comments.Replies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files"
        \.fileId
        "comments"
        \.commentId
        "replies"
        \.replyId
        HTTP.Query.form(GoogleDriveContracts.API.Files.Comments.Replies.Request.GetQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Comments.Replies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "drive/v3/files"
        \.fileId
        "comments"
        \.commentId
        "replies"
        \.replyId
        HTTP.Query.form(GoogleDriveContracts.API.Files.Comments.Replies.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Comments.Replies.Request.Update.self)
    }
}

extension GoogleDriveContracts.API.Files.Comments.Replies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "drive/v3/files"
        \.fileId
        "comments"
        \.commentId
        "replies"
        \.replyId
    }
}

extension GoogleDriveContracts.API.Files.Comments.Replies {
    public enum Request {}
}

extension GoogleDriveContracts.API.Files.Comments.Replies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("includeDeleted")
        public var includeDeleted: Bool?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(includeDeleted: Bool? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.includeDeleted = includeDeleted
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Comments.Replies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Comments.Replies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: String?
        @Named("assigneeEmailAddress")
        public var assigneeEmailAddress: String?
        public var author: Google.Drive.User?
        public var content: String?
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deleted: Bool?
        @Named("htmlContent")
        public var htmlContent: String?
        public var id: String?
        public var kind: String?
        @Named("mentionedEmailAddresses")
        public var mentionedEmailAddresses: [String]?
        @Named("modifiedTime")
        public var modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            action: String? = nil,
            assigneeEmailAddress: String? = nil,
            author: Google.Drive.User? = nil,
            content: String? = nil,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deleted: Bool? = nil,
            htmlContent: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            mentionedEmailAddresses: [String]? = nil,
            modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.action = action
            self.assigneeEmailAddress = assigneeEmailAddress
            self.author = author
            self.content = content
            self.createdTime = createdTime
            self.deleted = deleted
            self.htmlContent = htmlContent
            self.id = id
            self.kind = kind
            self.mentionedEmailAddresses = mentionedEmailAddresses
            self.modifiedTime = modifiedTime
        }
    }
}

extension GoogleDriveContracts.API.Files.Comments.Replies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("includeDeleted")
        public var includeDeleted: Bool?
        public var fields: String?

        public init(includeDeleted: Bool? = nil, fields: String? = nil) {
            self.includeDeleted = includeDeleted
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Comments.Replies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Comments.Replies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var action: String?
        @Named("assigneeEmailAddress")
        public var assigneeEmailAddress: String?
        public var author: Google.Drive.User?
        public var content: String?
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deleted: Bool?
        @Named("htmlContent")
        public var htmlContent: String?
        public var id: String?
        public var kind: String?
        @Named("mentionedEmailAddresses")
        public var mentionedEmailAddresses: [String]?
        @Named("modifiedTime")
        public var modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            action: String? = nil,
            assigneeEmailAddress: String? = nil,
            author: Google.Drive.User? = nil,
            content: String? = nil,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deleted: Bool? = nil,
            htmlContent: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            mentionedEmailAddresses: [String]? = nil,
            modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.action = action
            self.assigneeEmailAddress = assigneeEmailAddress
            self.author = author
            self.content = content
            self.createdTime = createdTime
            self.deleted = deleted
            self.htmlContent = htmlContent
            self.id = id
            self.kind = kind
            self.mentionedEmailAddresses = mentionedEmailAddresses
            self.modifiedTime = modifiedTime
        }
    }
}
