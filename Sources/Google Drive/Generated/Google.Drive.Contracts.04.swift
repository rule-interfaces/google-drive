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
    public struct Revisions: Revisions.Interface, Sendable {
        public protocol Interface {
            var download: GoogleDriveContracts.API.Files.Revisions.Download { get }
            func get(fileId: String, revisionId: String, _ query: GoogleDriveContracts.API.Files.Revisions.Request.GetQuery) async throws(Google.Drive.Failure) -> Google.Drive.Revision
            func update(
                fileId: String,
                revisionId: String,
                _ query: GoogleDriveContracts.API.Files.Revisions.Request.UpdateQuery,
                _ request: GoogleDriveContracts.API.Files.Revisions.Request.Update
            ) async throws(Google.Drive.Failure) -> Google.Drive.Revision
            func delete(fileId: String, revisionId: String) async throws(Google.Drive.Failure)
            func list(fileId: String, _ query: GoogleDriveContracts.API.Files.Revisions.Request.ListQuery) async throws(Google.Drive.Failure) -> Google.Drive.RevisionList
        }
    }
}

extension GoogleDriveContracts.API.Files.Revisions: HTTP.Interface {}

extension GoogleDriveContracts.API.Files.Revisions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files"
        \.fileId
        "revisions"
        \.revisionId
        HTTP.Query.form(GoogleDriveContracts.API.Files.Revisions.Request.GetQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Revisions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "drive/v3/files"
        \.fileId
        "revisions"
        \.revisionId
        HTTP.Query.form(GoogleDriveContracts.API.Files.Revisions.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Revisions.Request.Update.self)
    }
}

extension GoogleDriveContracts.API.Files.Revisions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "drive/v3/files"
        \.fileId
        "revisions"
        \.revisionId
    }
}

extension GoogleDriveContracts.API.Files.Revisions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files"
        \.fileId
        "revisions"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Revisions.Request.ListQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Revisions {
    public enum Request {}
}

extension GoogleDriveContracts.API.Files.Revisions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("acknowledgeAbuse")
        public var acknowledgeAbuse: Bool?
        public var fields: String?

        public init(acknowledgeAbuse: Bool? = nil, fields: String? = nil) {
            self.acknowledgeAbuse = acknowledgeAbuse
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Revisions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Revisions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("exportLinks")
        public var exportLinks: [String: String]?
        public var id: String?
        @Named("keepForever")
        public var keepForever: Bool?
        public var kind: String?
        @Named("lastModifyingUser")
        public var lastModifyingUser: Google.Drive.User?
        @Named("md5Checksum")
        public var md5Checksum: String?
        @Named("mimeType")
        public var mimeType: String?
        @Named("modifiedTime")
        public var modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("originalFilename")
        public var originalFilename: String?
        @Named("publishAuto")
        public var publishAuto: Bool?
        public var published: Bool?
        @Named("publishedLink")
        public var publishedLink: String?
        @Named("publishedOutsideDomain")
        public var publishedOutsideDomain: Bool?
        public var size: Coder::Coder.Text<Int64>?

        public init(
            exportLinks: [String: String]? = nil,
            id: String? = nil,
            keepForever: Bool? = nil,
            kind: String? = nil,
            lastModifyingUser: Google.Drive.User? = nil,
            md5Checksum: String? = nil,
            mimeType: String? = nil,
            modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            originalFilename: String? = nil,
            publishAuto: Bool? = nil,
            published: Bool? = nil,
            publishedLink: String? = nil,
            publishedOutsideDomain: Bool? = nil,
            size: Coder::Coder.Text<Int64>? = nil
        ) {
            self.exportLinks = exportLinks
            self.id = id
            self.keepForever = keepForever
            self.kind = kind
            self.lastModifyingUser = lastModifyingUser
            self.md5Checksum = md5Checksum
            self.mimeType = mimeType
            self.modifiedTime = modifiedTime
            self.originalFilename = originalFilename
            self.publishAuto = publishAuto
            self.published = published
            self.publishedLink = publishedLink
            self.publishedOutsideDomain = publishedOutsideDomain
            self.size = size
        }
    }
}

extension GoogleDriveContracts.API.Files.Revisions.Request {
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
