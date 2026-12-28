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

extension GoogleDriveContracts.API.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            var replies: GoogleDriveContracts.API.Files.Comments.Replies { get }
            func list(fileId: String, _ query: GoogleDriveContracts.API.Files.Comments.Request.ListQuery) async throws(Google.Drive.Failure) -> Google.Drive.CommentList
            func create(
                fileId: String,
                _ query: GoogleDriveContracts.API.Files.Comments.Request.CreateQuery,
                _ request: GoogleDriveContracts.API.Files.Comments.Request.Create
            ) async throws(Google.Drive.Failure) -> Google.Drive.Comment
            func get(fileId: String, commentId: String, _ query: GoogleDriveContracts.API.Files.Comments.Request.GetQuery) async throws(Google.Drive.Failure) -> Google.Drive.Comment
            func update(
                fileId: String,
                commentId: String,
                _ query: GoogleDriveContracts.API.Files.Comments.Request.UpdateQuery,
                _ request: GoogleDriveContracts.API.Files.Comments.Request.Update
            ) async throws(Google.Drive.Failure) -> Google.Drive.Comment
            func delete(fileId: String, commentId: String) async throws(Google.Drive.Failure)
        }
    }
}

extension GoogleDriveContracts.API.Files.Comments: HTTP.Interface {}

extension GoogleDriveContracts.API.Files.Comments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files"
        \.fileId
        "comments"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Comments.Request.ListQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Comments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/files"
        \.fileId
        "comments"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Comments.Request.CreateQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Comments.Request.Create.self)
    }
}

extension GoogleDriveContracts.API.Files.Comments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files"
        \.fileId
        "comments"
        \.commentId
        HTTP.Query.form(GoogleDriveContracts.API.Files.Comments.Request.GetQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Comments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "drive/v3/files"
        \.fileId
        "comments"
        \.commentId
        HTTP.Query.form(GoogleDriveContracts.API.Files.Comments.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Comments.Request.Update.self)
    }
}

extension GoogleDriveContracts.API.Files.Comments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "drive/v3/files"
        \.fileId
        "comments"
        \.commentId
    }
}

extension GoogleDriveContracts.API.Files.Comments {
    public enum Request {}
}

extension GoogleDriveContracts.API.Files.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("includeDeleted")
        public var includeDeleted: Bool?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("startModifiedTime")
        public var startModifiedTime: String?
        public var fields: String?

        public init(includeDeleted: Bool? = nil, pageSize: Int32? = nil, pageToken: String? = nil, startModifiedTime: String? = nil, fields: String? = nil) {
            self.includeDeleted = includeDeleted
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.startModifiedTime = startModifiedTime
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var anchor: String?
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
        @Named("quotedFileContent")
        public var quotedFileContent: GoogleDriveContracts.API.Files.Comments.Request.Create.QuotedFileContent?
        public var replies: [Google.Drive.Reply]?
        public var resolved: Bool?

        public init(
            anchor: String? = nil,
            assigneeEmailAddress: String? = nil,
            author: Google.Drive.User? = nil,
            content: String? = nil,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deleted: Bool? = nil,
            htmlContent: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            mentionedEmailAddresses: [String]? = nil,
            modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            quotedFileContent: GoogleDriveContracts.API.Files.Comments.Request.Create.QuotedFileContent? = nil,
            replies: [Google.Drive.Reply]? = nil,
            resolved: Bool? = nil
        ) {
            self.anchor = anchor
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
            self.quotedFileContent = quotedFileContent
            self.replies = replies
            self.resolved = resolved
        }
    }
}

extension GoogleDriveContracts.API.Files.Comments.Request {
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

extension GoogleDriveContracts.API.Files.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Comments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var anchor: String?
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
        @Named("quotedFileContent")
        public var quotedFileContent: GoogleDriveContracts.API.Files.Comments.Request.Update.QuotedFileContent?
        public var replies: [Google.Drive.Reply]?
        public var resolved: Bool?

        public init(
            anchor: String? = nil,
            assigneeEmailAddress: String? = nil,
            author: Google.Drive.User? = nil,
            content: String? = nil,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deleted: Bool? = nil,
            htmlContent: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            mentionedEmailAddresses: [String]? = nil,
            modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            quotedFileContent: GoogleDriveContracts.API.Files.Comments.Request.Update.QuotedFileContent? = nil,
            replies: [Google.Drive.Reply]? = nil,
            resolved: Bool? = nil
        ) {
            self.anchor = anchor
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
            self.quotedFileContent = quotedFileContent
            self.replies = replies
            self.resolved = resolved
        }
    }
}

extension GoogleDriveContracts.API.Files.Comments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotedFileContent: Hashable, Sendable, JSON.Coded {
        @Named("mimeType")
        public var mimeType: String?
        public var value: String?

        public init(mimeType: String? = nil, value: String? = nil) {
            self.mimeType = mimeType
            self.value = value
        }
    }
}

extension GoogleDriveContracts.API.Files.Comments.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotedFileContent: Hashable, Sendable, JSON.Coded {
        @Named("mimeType")
        public var mimeType: String?
        public var value: String?

        public init(mimeType: String? = nil, value: String? = nil) {
            self.mimeType = mimeType
            self.value = value
        }
    }
}
