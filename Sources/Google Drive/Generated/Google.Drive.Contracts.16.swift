public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4648
public import Form_Macros
public import Google_Drive_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4648
public import JSON_Macros

extension GoogleDriveContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var upload: GoogleDriveContracts.API.Files.Upload { get }
            var download: GoogleDriveContracts.API.Files.Download { get }
            var revisions: GoogleDriveContracts.API.Files.Revisions { get }
            var accessproposals: GoogleDriveContracts.API.Files.Accessproposals { get }
            var approvals: GoogleDriveContracts.API.Files.Approvals { get }
            var comments: GoogleDriveContracts.API.Files.Comments { get }
            var resumable: GoogleDriveContracts.API.Files.Resumable { get }
            var trash: GoogleDriveContracts.API.Files.Trash { get }
            var export: GoogleDriveContracts.API.Files.Export { get }
            var generateCseToken: GoogleDriveContracts.API.Files.GenerateCseToken { get }
            var generateIds: GoogleDriveContracts.API.Files.GenerateIds { get }
            var listLabels: GoogleDriveContracts.API.Files.ListLabels { get }
            var permissions: GoogleDriveContracts.API.Files.Permissions { get }
            func copy(
                fileId: String,
                _ query: GoogleDriveContracts.API.Files.Request.CopyQuery,
                _ request: GoogleDriveContracts.API.Files.Request.Copy
            ) async throws(Google.Drive.Failure) -> Google.Drive.File
            func list(_ query: GoogleDriveContracts.API.Files.Request.ListQuery) async throws(Google.Drive.Failure) -> Google.Drive.FileList
            func create(_ query: GoogleDriveContracts.API.Files.Request.CreateQuery, _ request: GoogleDriveContracts.API.Files.Request.Create) async throws(Google.Drive.Failure) -> Google.Drive.File
            func get(fileId: String, _ query: GoogleDriveContracts.API.Files.Request.GetQuery) async throws(Google.Drive.Failure) -> Google.Drive.File
            func update(
                fileId: String,
                _ query: GoogleDriveContracts.API.Files.Request.UpdateQuery,
                _ request: GoogleDriveContracts.API.Files.Request.Update
            ) async throws(Google.Drive.Failure) -> Google.Drive.File
            func delete(fileId: String, _ query: GoogleDriveContracts.API.Files.Request.DeleteQuery) async throws(Google.Drive.Failure)
            func downloadFileId(fileId: String, _ query: GoogleDriveContracts.API.Files.Request.DownloadFileIdQuery) async throws(Google.Drive.Failure) -> Google.Drive.Operation
            func modifyLabels(
                fileId: String,
                _ query: GoogleDriveContracts.API.Files.Request.ModifyLabelsQuery,
                _ request: GoogleDriveContracts.API.Files.Request.ModifyLabels
            ) async throws(Google.Drive.Failure) -> Google.Drive.ModifyLabelsResponse
            func watch(
                fileId: String,
                _ query: GoogleDriveContracts.API.Files.Request.WatchQuery,
                _ request: GoogleDriveContracts.API.Files.Request.Watch
            ) async throws(Google.Drive.Failure) -> Google.Drive.Channel
        }
    }
}

extension GoogleDriveContracts.API.Files: HTTP.Interface {}

extension GoogleDriveContracts.API.Files.Copy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/files"
        \.fileId
        "copy"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Request.CopyQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Request.Copy.self)
    }
}

extension GoogleDriveContracts.API.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Request.ListQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/files"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Request.CreateQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Request.Create.self)
    }
}

extension GoogleDriveContracts.API.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("drive/v3/files/generateCseToken", "drive/v3/files/generateIds")
        "drive/v3/files"
        \.fileId
        HTTP.Query.form(GoogleDriveContracts.API.Files.Request.GetQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "drive/v3/files"
        \.fileId
        HTTP.Query.form(GoogleDriveContracts.API.Files.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Request.Update.self)
    }
}

extension GoogleDriveContracts.API.Files.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("drive/v3/files/trash")
        "drive/v3/files"
        \.fileId
        HTTP.Query.form(GoogleDriveContracts.API.Files.Request.DeleteQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.DownloadFileId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/files"
        \.fileId
        "download"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Request.DownloadFileIdQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.ModifyLabels: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/files"
        \.fileId
        "modifyLabels"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Request.ModifyLabelsQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Request.ModifyLabels.self)
    }
}

extension GoogleDriveContracts.API.Files.Watch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/files"
        \.fileId
        "watch"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Request.WatchQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Request.Watch.self)
    }
}

extension GoogleDriveContracts.API.Files {
    public enum Request {}
}

extension GoogleDriveContracts.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CopyQuery: Hashable, Sendable, Form.Coded {
        @Named("copyComments")
        public var copyComments: Bool?
        @Named("enforceSingleParent")
        public var enforceSingleParent: Bool?
        @Named("ignoreDefaultVisibility")
        public var ignoreDefaultVisibility: Bool?
        @Named("includeLabels")
        public var includeLabels: String?
        @Named("includePermissionsForView")
        public var includePermissionsForView: String?
        @Named("keepRevisionForever")
        public var keepRevisionForever: Bool?
        @Named("ocrLanguage")
        public var ocrLanguage: String?
        @Named("supportsAllDrives")
        public var supportsAllDrives: Bool?
        @Named("supportsTeamDrives")
        public var supportsTeamDrives: Bool?
        public var fields: String?

        public init(
            copyComments: Bool? = nil,
            enforceSingleParent: Bool? = nil,
            ignoreDefaultVisibility: Bool? = nil,
            includeLabels: String? = nil,
            includePermissionsForView: String? = nil,
            keepRevisionForever: Bool? = nil,
            ocrLanguage: String? = nil,
            supportsAllDrives: Bool? = nil,
            supportsTeamDrives: Bool? = nil,
            fields: String? = nil
        ) {
            self.copyComments = copyComments
            self.enforceSingleParent = enforceSingleParent
            self.ignoreDefaultVisibility = ignoreDefaultVisibility
            self.includeLabels = includeLabels
            self.includePermissionsForView = includePermissionsForView
            self.keepRevisionForever = keepRevisionForever
            self.ocrLanguage = ocrLanguage
            self.supportsAllDrives = supportsAllDrives
            self.supportsTeamDrives = supportsTeamDrives
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Copy: Hashable, Sendable, JSON.Coded {
        @Named("appProperties")
        public var appProperties: [String: String]?
        public var capabilities: GoogleDriveContracts.API.Files.Request.Copy.Capabilities?
        @Named("clientEncryptionDetails")
        public var clientEncryptionDetails: Google.Drive.ClientEncryptionDetails?
        @Named("contentHints")
        public var contentHints: GoogleDriveContracts.API.Files.Request.Copy.ContentHints?
        @Named("contentRestrictions")
        public var contentRestrictions: [Google.Drive.ContentRestriction]?
        @Named("copyRequiresWriterPermission")
        public var copyRequiresWriterPermission: Bool?
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("downloadRestrictions")
        public var downloadRestrictions: Google.Drive.DownloadRestrictionsMetadata?
        @Named("driveId")
        public var driveId: String?
        @Named("explicitlyTrashed")
        public var explicitlyTrashed: Bool?
        @Named("exportLinks")
        public var exportLinks: [String: String]?
        @Named("fileExtension")
        public var fileExtension: String?
        @Named("folderColorRgb")
        public var folderColorRgb: String?
        @Named("fullFileExtension")
        public var fullFileExtension: String?
        @Named("hasAugmentedPermissions")
        public var hasAugmentedPermissions: Bool?
        @Named("hasThumbnail")
        public var hasThumbnail: Bool?
        @Named("headRevisionId")
        public var headRevisionId: String?
        @Named("iconLink")
        public var iconLink: String?
        public var id: String?
        @Named("imageMediaMetadata")
        public var imageMediaMetadata: GoogleDriveContracts.API.Files.Request.Copy.ImageMediaMetadata?
        @Named("inheritedPermissionsDisabled")
        public var inheritedPermissionsDisabled: Bool?
        @Named("isAppAuthorized")
        public var isAppAuthorized: Bool?
        public var kind: String?
        @Named("labelInfo")
        public var labelInfo: GoogleDriveContracts.API.Files.Request.Copy.LabelInfo?
        @Named("lastModifyingUser")
        public var lastModifyingUser: Google.Drive.User?
        @Named("linkShareMetadata")
        public var linkShareMetadata: GoogleDriveContracts.API.Files.Request.Copy.LinkShareMetadata?
        @Named("md5Checksum")
        public var md5Checksum: String?
        @Named("mimeType")
        public var mimeType: String?
        @Named("modifiedByMe")
        public var modifiedByMe: Bool?
        @Named("modifiedByMeTime")
        public var modifiedByMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("modifiedTime")
        public var modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        @Named("originalFilename")
        public var originalFilename: String?
        @Named("ownedByMe")
        public var ownedByMe: Bool?
        public var owners: [Google.Drive.User]?
        public var parents: [String]?
        @Named("permissionIds")
        public var permissionIds: [String]?
        public var permissions: [Google.Drive.Permission]?
        public var properties: [String: String]?
        @Named("quotaBytesUsed")
        public var quotaBytesUsed: Coder::Coder.Text<Int64>?
        @Named("resourceKey")
        public var resourceKey: String?
        @Named("sha1Checksum")
        public var sha1Checksum: String?
        @Named("sha256Checksum")
        public var sha256Checksum: String?
        public var shared: Bool?
        @Named("sharedWithMeTime")
        public var sharedWithMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("sharingUser")
        public var sharingUser: Google.Drive.User?
        @Named("shortcutDetails")
        public var shortcutDetails: GoogleDriveContracts.API.Files.Request.Copy.ShortcutDetails?
        public var size: Coder::Coder.Text<Int64>?
        public var spaces: [String]?
        public var starred: Bool?
        @Named("teamDriveId")
        public var teamDriveId: String?
        @Named("thumbnailLink")
        public var thumbnailLink: String?
        @Named("thumbnailVersion")
        public var thumbnailVersion: Coder::Coder.Text<Int64>?
        public var trashed: Bool?
        @Named("trashedTime")
        public var trashedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("trashingUser")
        public var trashingUser: Google.Drive.User?
        public var version: Coder::Coder.Text<Int64>?
        @Named("videoMediaMetadata")
        public var videoMediaMetadata: GoogleDriveContracts.API.Files.Request.Copy.VideoMediaMetadata?
        @Named("viewedByMe")
        public var viewedByMe: Bool?
        @Named("viewedByMeTime")
        public var viewedByMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("viewersCanCopyContent")
        public var viewersCanCopyContent: Bool?
        @Named("webContentLink")
        public var webContentLink: String?
        @Named("webViewLink")
        public var webViewLink: String?
        @Named("writersCanShare")
        public var writersCanShare: Bool?

        @inline(never)
        public init(
            appProperties: [String: String]? = nil,
            capabilities: GoogleDriveContracts.API.Files.Request.Copy.Capabilities? = nil,
            clientEncryptionDetails: Google.Drive.ClientEncryptionDetails? = nil,
            contentHints: GoogleDriveContracts.API.Files.Request.Copy.ContentHints? = nil,
            contentRestrictions: [Google.Drive.ContentRestriction]? = nil,
            copyRequiresWriterPermission: Bool? = nil,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            downloadRestrictions: Google.Drive.DownloadRestrictionsMetadata? = nil,
            driveId: String? = nil,
            explicitlyTrashed: Bool? = nil,
            exportLinks: [String: String]? = nil,
            fileExtension: String? = nil,
            folderColorRgb: String? = nil,
            fullFileExtension: String? = nil,
            hasAugmentedPermissions: Bool? = nil,
            hasThumbnail: Bool? = nil,
            headRevisionId: String? = nil,
            iconLink: String? = nil,
            id: String? = nil,
            imageMediaMetadata: GoogleDriveContracts.API.Files.Request.Copy.ImageMediaMetadata? = nil,
            inheritedPermissionsDisabled: Bool? = nil,
            isAppAuthorized: Bool? = nil,
            kind: String? = nil,
            labelInfo: GoogleDriveContracts.API.Files.Request.Copy.LabelInfo? = nil,
            lastModifyingUser: Google.Drive.User? = nil,
            linkShareMetadata: GoogleDriveContracts.API.Files.Request.Copy.LinkShareMetadata? = nil,
            md5Checksum: String? = nil,
            mimeType: String? = nil,
            modifiedByMe: Bool? = nil,
            modifiedByMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            originalFilename: String? = nil,
            ownedByMe: Bool? = nil,
            owners: [Google.Drive.User]? = nil,
            parents: [String]? = nil,
            permissionIds: [String]? = nil,
            permissions: [Google.Drive.Permission]? = nil,
            properties: [String: String]? = nil,
            quotaBytesUsed: Coder::Coder.Text<Int64>? = nil,
            resourceKey: String? = nil,
            sha1Checksum: String? = nil,
            sha256Checksum: String? = nil,
            shared: Bool? = nil,
            sharedWithMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sharingUser: Google.Drive.User? = nil,
            shortcutDetails: GoogleDriveContracts.API.Files.Request.Copy.ShortcutDetails? = nil,
            size: Coder::Coder.Text<Int64>? = nil,
            spaces: [String]? = nil,
            starred: Bool? = nil,
            teamDriveId: String? = nil,
            thumbnailLink: String? = nil,
            thumbnailVersion: Coder::Coder.Text<Int64>? = nil,
            trashed: Bool? = nil,
            trashedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trashingUser: Google.Drive.User? = nil,
            version: Coder::Coder.Text<Int64>? = nil,
            videoMediaMetadata: GoogleDriveContracts.API.Files.Request.Copy.VideoMediaMetadata? = nil,
            viewedByMe: Bool? = nil,
            viewedByMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            viewersCanCopyContent: Bool? = nil,
            webContentLink: String? = nil,
            webViewLink: String? = nil,
            writersCanShare: Bool? = nil
        ) {
            self.appProperties = appProperties
            self.capabilities = capabilities
            self.clientEncryptionDetails = clientEncryptionDetails
            self.contentHints = contentHints
            self.contentRestrictions = contentRestrictions
            self.copyRequiresWriterPermission = copyRequiresWriterPermission
            self.createdTime = createdTime
            self.description = description
            self.downloadRestrictions = downloadRestrictions
            self.driveId = driveId
            self.explicitlyTrashed = explicitlyTrashed
            self.exportLinks = exportLinks
            self.fileExtension = fileExtension
            self.folderColorRgb = folderColorRgb
            self.fullFileExtension = fullFileExtension
            self.hasAugmentedPermissions = hasAugmentedPermissions
            self.hasThumbnail = hasThumbnail
            self.headRevisionId = headRevisionId
            self.iconLink = iconLink
            self.id = id
            self.imageMediaMetadata = imageMediaMetadata
            self.inheritedPermissionsDisabled = inheritedPermissionsDisabled
            self.isAppAuthorized = isAppAuthorized
            self.kind = kind
            self.labelInfo = labelInfo
            self.lastModifyingUser = lastModifyingUser
            self.linkShareMetadata = linkShareMetadata
            self.md5Checksum = md5Checksum
            self.mimeType = mimeType
            self.modifiedByMe = modifiedByMe
            self.modifiedByMeTime = modifiedByMeTime
            self.modifiedTime = modifiedTime
            self.name = name
            self.originalFilename = originalFilename
            self.ownedByMe = ownedByMe
            self.owners = owners
            self.parents = parents
            self.permissionIds = permissionIds
            self.permissions = permissions
            self.properties = properties
            self.quotaBytesUsed = quotaBytesUsed
            self.resourceKey = resourceKey
            self.sha1Checksum = sha1Checksum
            self.sha256Checksum = sha256Checksum
            self.shared = shared
            self.sharedWithMeTime = sharedWithMeTime
            self.sharingUser = sharingUser
            self.shortcutDetails = shortcutDetails
            self.size = size
            self.spaces = spaces
            self.starred = starred
            self.teamDriveId = teamDriveId
            self.thumbnailLink = thumbnailLink
            self.thumbnailVersion = thumbnailVersion
            self.trashed = trashed
            self.trashedTime = trashedTime
            self.trashingUser = trashingUser
            self.version = version
            self.videoMediaMetadata = videoMediaMetadata
            self.viewedByMe = viewedByMe
            self.viewedByMeTime = viewedByMeTime
            self.viewersCanCopyContent = viewersCanCopyContent
            self.webContentLink = webContentLink
            self.webViewLink = webViewLink
            self.writersCanShare = writersCanShare
        }
    }
}

extension GoogleDriveContracts.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var corpora: String?
        public var corpus: GoogleDriveContracts.API.Files.Request.ListQuery.Corpus?
        @Named("driveId")
        public var driveId: String?
        @Named("includeItemsFromAllDrives")
        public var includeItemsFromAllDrives: Bool?
        @Named("includeLabels")
        public var includeLabels: String?
        @Named("includePermissionsForView")
        public var includePermissionsForView: String?
        @Named("includeTeamDriveItems")
        public var includeTeamDriveItems: Bool?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var q: String?
        public var spaces: String?
        @Named("supportsAllDrives")
        public var supportsAllDrives: Bool?
        @Named("supportsTeamDrives")
        public var supportsTeamDrives: Bool?
        @Named("teamDriveId")
        public var teamDriveId: String?
        public var fields: String?

        public init(
            corpora: String? = nil,
            corpus: GoogleDriveContracts.API.Files.Request.ListQuery.Corpus? = nil,
            driveId: String? = nil,
            includeItemsFromAllDrives: Bool? = nil,
            includeLabels: String? = nil,
            includePermissionsForView: String? = nil,
            includeTeamDriveItems: Bool? = nil,
            orderBy: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            q: String? = nil,
            spaces: String? = nil,
            supportsAllDrives: Bool? = nil,
            supportsTeamDrives: Bool? = nil,
            teamDriveId: String? = nil,
            fields: String? = nil
        ) {
            self.corpora = corpora
            self.corpus = corpus
            self.driveId = driveId
            self.includeItemsFromAllDrives = includeItemsFromAllDrives
            self.includeLabels = includeLabels
            self.includePermissionsForView = includePermissionsForView
            self.includeTeamDriveItems = includeTeamDriveItems
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.q = q
            self.spaces = spaces
            self.supportsAllDrives = supportsAllDrives
            self.supportsTeamDrives = supportsTeamDrives
            self.teamDriveId = teamDriveId
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("enforceSingleParent")
        public var enforceSingleParent: Bool?
        @Named("ignoreDefaultVisibility")
        public var ignoreDefaultVisibility: Bool?
        @Named("includeLabels")
        public var includeLabels: String?
        @Named("includePermissionsForView")
        public var includePermissionsForView: String?
        @Named("keepRevisionForever")
        public var keepRevisionForever: Bool?
        @Named("ocrLanguage")
        public var ocrLanguage: String?
        @Named("supportsAllDrives")
        public var supportsAllDrives: Bool?
        @Named("supportsTeamDrives")
        public var supportsTeamDrives: Bool?
        @Named("useContentAsIndexableText")
        public var useContentAsIndexableText: Bool?
        public var fields: String?

        public init(
            enforceSingleParent: Bool? = nil,
            ignoreDefaultVisibility: Bool? = nil,
            includeLabels: String? = nil,
            includePermissionsForView: String? = nil,
            keepRevisionForever: Bool? = nil,
            ocrLanguage: String? = nil,
            supportsAllDrives: Bool? = nil,
            supportsTeamDrives: Bool? = nil,
            useContentAsIndexableText: Bool? = nil,
            fields: String? = nil
        ) {
            self.enforceSingleParent = enforceSingleParent
            self.ignoreDefaultVisibility = ignoreDefaultVisibility
            self.includeLabels = includeLabels
            self.includePermissionsForView = includePermissionsForView
            self.keepRevisionForever = keepRevisionForever
            self.ocrLanguage = ocrLanguage
            self.supportsAllDrives = supportsAllDrives
            self.supportsTeamDrives = supportsTeamDrives
            self.useContentAsIndexableText = useContentAsIndexableText
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("appProperties")
        public var appProperties: [String: String]?
        public var capabilities: GoogleDriveContracts.API.Files.Request.Create.Capabilities?
        @Named("clientEncryptionDetails")
        public var clientEncryptionDetails: Google.Drive.ClientEncryptionDetails?
        @Named("contentHints")
        public var contentHints: GoogleDriveContracts.API.Files.Request.Create.ContentHints?
        @Named("contentRestrictions")
        public var contentRestrictions: [Google.Drive.ContentRestriction]?
        @Named("copyRequiresWriterPermission")
        public var copyRequiresWriterPermission: Bool?
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("downloadRestrictions")
        public var downloadRestrictions: Google.Drive.DownloadRestrictionsMetadata?
        @Named("driveId")
        public var driveId: String?
        @Named("explicitlyTrashed")
        public var explicitlyTrashed: Bool?
        @Named("exportLinks")
        public var exportLinks: [String: String]?
        @Named("fileExtension")
        public var fileExtension: String?
        @Named("folderColorRgb")
        public var folderColorRgb: String?
        @Named("fullFileExtension")
        public var fullFileExtension: String?
        @Named("hasAugmentedPermissions")
        public var hasAugmentedPermissions: Bool?
        @Named("hasThumbnail")
        public var hasThumbnail: Bool?
        @Named("headRevisionId")
        public var headRevisionId: String?
        @Named("iconLink")
        public var iconLink: String?
        public var id: String?
        @Named("imageMediaMetadata")
        public var imageMediaMetadata: GoogleDriveContracts.API.Files.Request.Create.ImageMediaMetadata?
        @Named("inheritedPermissionsDisabled")
        public var inheritedPermissionsDisabled: Bool?
        @Named("isAppAuthorized")
        public var isAppAuthorized: Bool?
        public var kind: String?
        @Named("labelInfo")
        public var labelInfo: GoogleDriveContracts.API.Files.Request.Create.LabelInfo?
        @Named("lastModifyingUser")
        public var lastModifyingUser: Google.Drive.User?
        @Named("linkShareMetadata")
        public var linkShareMetadata: GoogleDriveContracts.API.Files.Request.Create.LinkShareMetadata?
        @Named("md5Checksum")
        public var md5Checksum: String?
        @Named("mimeType")
        public var mimeType: String?
        @Named("modifiedByMe")
        public var modifiedByMe: Bool?
        @Named("modifiedByMeTime")
        public var modifiedByMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("modifiedTime")
        public var modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        @Named("originalFilename")
        public var originalFilename: String?
        @Named("ownedByMe")
        public var ownedByMe: Bool?
        public var owners: [Google.Drive.User]?
        public var parents: [String]?
        @Named("permissionIds")
        public var permissionIds: [String]?
        public var permissions: [Google.Drive.Permission]?
        public var properties: [String: String]?
        @Named("quotaBytesUsed")
        public var quotaBytesUsed: Coder::Coder.Text<Int64>?
        @Named("resourceKey")
        public var resourceKey: String?
        @Named("sha1Checksum")
        public var sha1Checksum: String?
        @Named("sha256Checksum")
        public var sha256Checksum: String?
        public var shared: Bool?
        @Named("sharedWithMeTime")
        public var sharedWithMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("sharingUser")
        public var sharingUser: Google.Drive.User?
        @Named("shortcutDetails")
        public var shortcutDetails: GoogleDriveContracts.API.Files.Request.Create.ShortcutDetails?
        public var size: Coder::Coder.Text<Int64>?
        public var spaces: [String]?
        public var starred: Bool?
        @Named("teamDriveId")
        public var teamDriveId: String?
        @Named("thumbnailLink")
        public var thumbnailLink: String?
        @Named("thumbnailVersion")
        public var thumbnailVersion: Coder::Coder.Text<Int64>?
        public var trashed: Bool?
        @Named("trashedTime")
        public var trashedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("trashingUser")
        public var trashingUser: Google.Drive.User?
        public var version: Coder::Coder.Text<Int64>?
        @Named("videoMediaMetadata")
        public var videoMediaMetadata: GoogleDriveContracts.API.Files.Request.Create.VideoMediaMetadata?
        @Named("viewedByMe")
        public var viewedByMe: Bool?
        @Named("viewedByMeTime")
        public var viewedByMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("viewersCanCopyContent")
        public var viewersCanCopyContent: Bool?
        @Named("webContentLink")
        public var webContentLink: String?
        @Named("webViewLink")
        public var webViewLink: String?
        @Named("writersCanShare")
        public var writersCanShare: Bool?

        @inline(never)
        public init(
            appProperties: [String: String]? = nil,
            capabilities: GoogleDriveContracts.API.Files.Request.Create.Capabilities? = nil,
            clientEncryptionDetails: Google.Drive.ClientEncryptionDetails? = nil,
            contentHints: GoogleDriveContracts.API.Files.Request.Create.ContentHints? = nil,
            contentRestrictions: [Google.Drive.ContentRestriction]? = nil,
            copyRequiresWriterPermission: Bool? = nil,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            downloadRestrictions: Google.Drive.DownloadRestrictionsMetadata? = nil,
            driveId: String? = nil,
            explicitlyTrashed: Bool? = nil,
            exportLinks: [String: String]? = nil,
            fileExtension: String? = nil,
            folderColorRgb: String? = nil,
            fullFileExtension: String? = nil,
            hasAugmentedPermissions: Bool? = nil,
            hasThumbnail: Bool? = nil,
            headRevisionId: String? = nil,
            iconLink: String? = nil,
            id: String? = nil,
            imageMediaMetadata: GoogleDriveContracts.API.Files.Request.Create.ImageMediaMetadata? = nil,
            inheritedPermissionsDisabled: Bool? = nil,
            isAppAuthorized: Bool? = nil,
            kind: String? = nil,
            labelInfo: GoogleDriveContracts.API.Files.Request.Create.LabelInfo? = nil,
            lastModifyingUser: Google.Drive.User? = nil,
            linkShareMetadata: GoogleDriveContracts.API.Files.Request.Create.LinkShareMetadata? = nil,
            md5Checksum: String? = nil,
            mimeType: String? = nil,
            modifiedByMe: Bool? = nil,
            modifiedByMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            originalFilename: String? = nil,
            ownedByMe: Bool? = nil,
            owners: [Google.Drive.User]? = nil,
            parents: [String]? = nil,
            permissionIds: [String]? = nil,
            permissions: [Google.Drive.Permission]? = nil,
            properties: [String: String]? = nil,
            quotaBytesUsed: Coder::Coder.Text<Int64>? = nil,
            resourceKey: String? = nil,
            sha1Checksum: String? = nil,
            sha256Checksum: String? = nil,
            shared: Bool? = nil,
            sharedWithMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sharingUser: Google.Drive.User? = nil,
            shortcutDetails: GoogleDriveContracts.API.Files.Request.Create.ShortcutDetails? = nil,
            size: Coder::Coder.Text<Int64>? = nil,
            spaces: [String]? = nil,
            starred: Bool? = nil,
            teamDriveId: String? = nil,
            thumbnailLink: String? = nil,
            thumbnailVersion: Coder::Coder.Text<Int64>? = nil,
            trashed: Bool? = nil,
            trashedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trashingUser: Google.Drive.User? = nil,
            version: Coder::Coder.Text<Int64>? = nil,
            videoMediaMetadata: GoogleDriveContracts.API.Files.Request.Create.VideoMediaMetadata? = nil,
            viewedByMe: Bool? = nil,
            viewedByMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            viewersCanCopyContent: Bool? = nil,
            webContentLink: String? = nil,
            webViewLink: String? = nil,
            writersCanShare: Bool? = nil
        ) {
            self.appProperties = appProperties
            self.capabilities = capabilities
            self.clientEncryptionDetails = clientEncryptionDetails
            self.contentHints = contentHints
            self.contentRestrictions = contentRestrictions
            self.copyRequiresWriterPermission = copyRequiresWriterPermission
            self.createdTime = createdTime
            self.description = description
            self.downloadRestrictions = downloadRestrictions
            self.driveId = driveId
            self.explicitlyTrashed = explicitlyTrashed
            self.exportLinks = exportLinks
            self.fileExtension = fileExtension
            self.folderColorRgb = folderColorRgb
            self.fullFileExtension = fullFileExtension
            self.hasAugmentedPermissions = hasAugmentedPermissions
            self.hasThumbnail = hasThumbnail
            self.headRevisionId = headRevisionId
            self.iconLink = iconLink
            self.id = id
            self.imageMediaMetadata = imageMediaMetadata
            self.inheritedPermissionsDisabled = inheritedPermissionsDisabled
            self.isAppAuthorized = isAppAuthorized
            self.kind = kind
            self.labelInfo = labelInfo
            self.lastModifyingUser = lastModifyingUser
            self.linkShareMetadata = linkShareMetadata
            self.md5Checksum = md5Checksum
            self.mimeType = mimeType
            self.modifiedByMe = modifiedByMe
            self.modifiedByMeTime = modifiedByMeTime
            self.modifiedTime = modifiedTime
            self.name = name
            self.originalFilename = originalFilename
            self.ownedByMe = ownedByMe
            self.owners = owners
            self.parents = parents
            self.permissionIds = permissionIds
            self.permissions = permissions
            self.properties = properties
            self.quotaBytesUsed = quotaBytesUsed
            self.resourceKey = resourceKey
            self.sha1Checksum = sha1Checksum
            self.sha256Checksum = sha256Checksum
            self.shared = shared
            self.sharedWithMeTime = sharedWithMeTime
            self.sharingUser = sharingUser
            self.shortcutDetails = shortcutDetails
            self.size = size
            self.spaces = spaces
            self.starred = starred
            self.teamDriveId = teamDriveId
            self.thumbnailLink = thumbnailLink
            self.thumbnailVersion = thumbnailVersion
            self.trashed = trashed
            self.trashedTime = trashedTime
            self.trashingUser = trashingUser
            self.version = version
            self.videoMediaMetadata = videoMediaMetadata
            self.viewedByMe = viewedByMe
            self.viewedByMeTime = viewedByMeTime
            self.viewersCanCopyContent = viewersCanCopyContent
            self.webContentLink = webContentLink
            self.webViewLink = webViewLink
            self.writersCanShare = writersCanShare
        }
    }
}

extension GoogleDriveContracts.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("acknowledgeAbuse")
        public var acknowledgeAbuse: Bool?
        @Named("includeLabels")
        public var includeLabels: String?
        @Named("includePermissionsForView")
        public var includePermissionsForView: String?
        @Named("supportsAllDrives")
        public var supportsAllDrives: Bool?
        @Named("supportsTeamDrives")
        public var supportsTeamDrives: Bool?
        public var fields: String?

        public init(
            acknowledgeAbuse: Bool? = nil,
            includeLabels: String? = nil,
            includePermissionsForView: String? = nil,
            supportsAllDrives: Bool? = nil,
            supportsTeamDrives: Bool? = nil,
            fields: String? = nil
        ) {
            self.acknowledgeAbuse = acknowledgeAbuse
            self.includeLabels = includeLabels
            self.includePermissionsForView = includePermissionsForView
            self.supportsAllDrives = supportsAllDrives
            self.supportsTeamDrives = supportsTeamDrives
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("addParents")
        public var addParents: String?
        @Named("enforceSingleParent")
        public var enforceSingleParent: Bool?
        @Named("includeLabels")
        public var includeLabels: String?
        @Named("includePermissionsForView")
        public var includePermissionsForView: String?
        @Named("keepRevisionForever")
        public var keepRevisionForever: Bool?
        @Named("ocrLanguage")
        public var ocrLanguage: String?
        @Named("removeParents")
        public var removeParents: String?
        @Named("supportsAllDrives")
        public var supportsAllDrives: Bool?
        @Named("supportsTeamDrives")
        public var supportsTeamDrives: Bool?
        @Named("useContentAsIndexableText")
        public var useContentAsIndexableText: Bool?
        public var fields: String?

        public init(
            addParents: String? = nil,
            enforceSingleParent: Bool? = nil,
            includeLabels: String? = nil,
            includePermissionsForView: String? = nil,
            keepRevisionForever: Bool? = nil,
            ocrLanguage: String? = nil,
            removeParents: String? = nil,
            supportsAllDrives: Bool? = nil,
            supportsTeamDrives: Bool? = nil,
            useContentAsIndexableText: Bool? = nil,
            fields: String? = nil
        ) {
            self.addParents = addParents
            self.enforceSingleParent = enforceSingleParent
            self.includeLabels = includeLabels
            self.includePermissionsForView = includePermissionsForView
            self.keepRevisionForever = keepRevisionForever
            self.ocrLanguage = ocrLanguage
            self.removeParents = removeParents
            self.supportsAllDrives = supportsAllDrives
            self.supportsTeamDrives = supportsTeamDrives
            self.useContentAsIndexableText = useContentAsIndexableText
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("appProperties")
        public var appProperties: [String: String]?
        public var capabilities: GoogleDriveContracts.API.Files.Request.Update.Capabilities?
        @Named("clientEncryptionDetails")
        public var clientEncryptionDetails: Google.Drive.ClientEncryptionDetails?
        @Named("contentHints")
        public var contentHints: GoogleDriveContracts.API.Files.Request.Update.ContentHints?
        @Named("contentRestrictions")
        public var contentRestrictions: [Google.Drive.ContentRestriction]?
        @Named("copyRequiresWriterPermission")
        public var copyRequiresWriterPermission: Bool?
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("downloadRestrictions")
        public var downloadRestrictions: Google.Drive.DownloadRestrictionsMetadata?
        @Named("driveId")
        public var driveId: String?
        @Named("explicitlyTrashed")
        public var explicitlyTrashed: Bool?
        @Named("exportLinks")
        public var exportLinks: [String: String]?
        @Named("fileExtension")
        public var fileExtension: String?
        @Named("folderColorRgb")
        public var folderColorRgb: String?
        @Named("fullFileExtension")
        public var fullFileExtension: String?
        @Named("hasAugmentedPermissions")
        public var hasAugmentedPermissions: Bool?
        @Named("hasThumbnail")
        public var hasThumbnail: Bool?
        @Named("headRevisionId")
        public var headRevisionId: String?
        @Named("iconLink")
        public var iconLink: String?
        public var id: String?
        @Named("imageMediaMetadata")
        public var imageMediaMetadata: GoogleDriveContracts.API.Files.Request.Update.ImageMediaMetadata?
        @Named("inheritedPermissionsDisabled")
        public var inheritedPermissionsDisabled: Bool?
        @Named("isAppAuthorized")
        public var isAppAuthorized: Bool?
        public var kind: String?
        @Named("labelInfo")
        public var labelInfo: GoogleDriveContracts.API.Files.Request.Update.LabelInfo?
        @Named("lastModifyingUser")
        public var lastModifyingUser: Google.Drive.User?
        @Named("linkShareMetadata")
        public var linkShareMetadata: GoogleDriveContracts.API.Files.Request.Update.LinkShareMetadata?
        @Named("md5Checksum")
        public var md5Checksum: String?
        @Named("mimeType")
        public var mimeType: String?
        @Named("modifiedByMe")
        public var modifiedByMe: Bool?
        @Named("modifiedByMeTime")
        public var modifiedByMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("modifiedTime")
        public var modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        @Named("originalFilename")
        public var originalFilename: String?
        @Named("ownedByMe")
        public var ownedByMe: Bool?
        public var owners: [Google.Drive.User]?
        public var parents: [String]?
        @Named("permissionIds")
        public var permissionIds: [String]?
        public var permissions: [Google.Drive.Permission]?
        public var properties: [String: String]?
        @Named("quotaBytesUsed")
        public var quotaBytesUsed: Coder::Coder.Text<Int64>?
        @Named("resourceKey")
        public var resourceKey: String?
        @Named("sha1Checksum")
        public var sha1Checksum: String?
        @Named("sha256Checksum")
        public var sha256Checksum: String?
        public var shared: Bool?
        @Named("sharedWithMeTime")
        public var sharedWithMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("sharingUser")
        public var sharingUser: Google.Drive.User?
        @Named("shortcutDetails")
        public var shortcutDetails: GoogleDriveContracts.API.Files.Request.Update.ShortcutDetails?
        public var size: Coder::Coder.Text<Int64>?
        public var spaces: [String]?
        public var starred: Bool?
        @Named("teamDriveId")
        public var teamDriveId: String?
        @Named("thumbnailLink")
        public var thumbnailLink: String?
        @Named("thumbnailVersion")
        public var thumbnailVersion: Coder::Coder.Text<Int64>?
        public var trashed: Bool?
        @Named("trashedTime")
        public var trashedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("trashingUser")
        public var trashingUser: Google.Drive.User?
        public var version: Coder::Coder.Text<Int64>?
        @Named("videoMediaMetadata")
        public var videoMediaMetadata: GoogleDriveContracts.API.Files.Request.Update.VideoMediaMetadata?
        @Named("viewedByMe")
        public var viewedByMe: Bool?
        @Named("viewedByMeTime")
        public var viewedByMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("viewersCanCopyContent")
        public var viewersCanCopyContent: Bool?
        @Named("webContentLink")
        public var webContentLink: String?
        @Named("webViewLink")
        public var webViewLink: String?
        @Named("writersCanShare")
        public var writersCanShare: Bool?

        @inline(never)
        public init(
            appProperties: [String: String]? = nil,
            capabilities: GoogleDriveContracts.API.Files.Request.Update.Capabilities? = nil,
            clientEncryptionDetails: Google.Drive.ClientEncryptionDetails? = nil,
            contentHints: GoogleDriveContracts.API.Files.Request.Update.ContentHints? = nil,
            contentRestrictions: [Google.Drive.ContentRestriction]? = nil,
            copyRequiresWriterPermission: Bool? = nil,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            downloadRestrictions: Google.Drive.DownloadRestrictionsMetadata? = nil,
            driveId: String? = nil,
            explicitlyTrashed: Bool? = nil,
            exportLinks: [String: String]? = nil,
            fileExtension: String? = nil,
            folderColorRgb: String? = nil,
            fullFileExtension: String? = nil,
            hasAugmentedPermissions: Bool? = nil,
            hasThumbnail: Bool? = nil,
            headRevisionId: String? = nil,
            iconLink: String? = nil,
            id: String? = nil,
            imageMediaMetadata: GoogleDriveContracts.API.Files.Request.Update.ImageMediaMetadata? = nil,
            inheritedPermissionsDisabled: Bool? = nil,
            isAppAuthorized: Bool? = nil,
            kind: String? = nil,
            labelInfo: GoogleDriveContracts.API.Files.Request.Update.LabelInfo? = nil,
            lastModifyingUser: Google.Drive.User? = nil,
            linkShareMetadata: GoogleDriveContracts.API.Files.Request.Update.LinkShareMetadata? = nil,
            md5Checksum: String? = nil,
            mimeType: String? = nil,
            modifiedByMe: Bool? = nil,
            modifiedByMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            originalFilename: String? = nil,
            ownedByMe: Bool? = nil,
            owners: [Google.Drive.User]? = nil,
            parents: [String]? = nil,
            permissionIds: [String]? = nil,
            permissions: [Google.Drive.Permission]? = nil,
            properties: [String: String]? = nil,
            quotaBytesUsed: Coder::Coder.Text<Int64>? = nil,
            resourceKey: String? = nil,
            sha1Checksum: String? = nil,
            sha256Checksum: String? = nil,
            shared: Bool? = nil,
            sharedWithMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sharingUser: Google.Drive.User? = nil,
            shortcutDetails: GoogleDriveContracts.API.Files.Request.Update.ShortcutDetails? = nil,
            size: Coder::Coder.Text<Int64>? = nil,
            spaces: [String]? = nil,
            starred: Bool? = nil,
            teamDriveId: String? = nil,
            thumbnailLink: String? = nil,
            thumbnailVersion: Coder::Coder.Text<Int64>? = nil,
            trashed: Bool? = nil,
            trashedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trashingUser: Google.Drive.User? = nil,
            version: Coder::Coder.Text<Int64>? = nil,
            videoMediaMetadata: GoogleDriveContracts.API.Files.Request.Update.VideoMediaMetadata? = nil,
            viewedByMe: Bool? = nil,
            viewedByMeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            viewersCanCopyContent: Bool? = nil,
            webContentLink: String? = nil,
            webViewLink: String? = nil,
            writersCanShare: Bool? = nil
        ) {
            self.appProperties = appProperties
            self.capabilities = capabilities
            self.clientEncryptionDetails = clientEncryptionDetails
            self.contentHints = contentHints
            self.contentRestrictions = contentRestrictions
            self.copyRequiresWriterPermission = copyRequiresWriterPermission
            self.createdTime = createdTime
            self.description = description
            self.downloadRestrictions = downloadRestrictions
            self.driveId = driveId
            self.explicitlyTrashed = explicitlyTrashed
            self.exportLinks = exportLinks
            self.fileExtension = fileExtension
            self.folderColorRgb = folderColorRgb
            self.fullFileExtension = fullFileExtension
            self.hasAugmentedPermissions = hasAugmentedPermissions
            self.hasThumbnail = hasThumbnail
            self.headRevisionId = headRevisionId
            self.iconLink = iconLink
            self.id = id
            self.imageMediaMetadata = imageMediaMetadata
            self.inheritedPermissionsDisabled = inheritedPermissionsDisabled
            self.isAppAuthorized = isAppAuthorized
            self.kind = kind
            self.labelInfo = labelInfo
            self.lastModifyingUser = lastModifyingUser
            self.linkShareMetadata = linkShareMetadata
            self.md5Checksum = md5Checksum
            self.mimeType = mimeType
            self.modifiedByMe = modifiedByMe
            self.modifiedByMeTime = modifiedByMeTime
            self.modifiedTime = modifiedTime
            self.name = name
            self.originalFilename = originalFilename
            self.ownedByMe = ownedByMe
            self.owners = owners
            self.parents = parents
            self.permissionIds = permissionIds
            self.permissions = permissions
            self.properties = properties
            self.quotaBytesUsed = quotaBytesUsed
            self.resourceKey = resourceKey
            self.sha1Checksum = sha1Checksum
            self.sha256Checksum = sha256Checksum
            self.shared = shared
            self.sharedWithMeTime = sharedWithMeTime
            self.sharingUser = sharingUser
            self.shortcutDetails = shortcutDetails
            self.size = size
            self.spaces = spaces
            self.starred = starred
            self.teamDriveId = teamDriveId
            self.thumbnailLink = thumbnailLink
            self.thumbnailVersion = thumbnailVersion
            self.trashed = trashed
            self.trashedTime = trashedTime
            self.trashingUser = trashingUser
            self.version = version
            self.videoMediaMetadata = videoMediaMetadata
            self.viewedByMe = viewedByMe
            self.viewedByMeTime = viewedByMeTime
            self.viewersCanCopyContent = viewersCanCopyContent
            self.webContentLink = webContentLink
            self.webViewLink = webViewLink
            self.writersCanShare = writersCanShare
        }
    }
}

extension GoogleDriveContracts.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("enforceSingleParent")
        public var enforceSingleParent: Bool?
        @Named("supportsAllDrives")
        public var supportsAllDrives: Bool?
        @Named("supportsTeamDrives")
        public var supportsTeamDrives: Bool?

        public init(enforceSingleParent: Bool? = nil, supportsAllDrives: Bool? = nil, supportsTeamDrives: Bool? = nil) {
            self.enforceSingleParent = enforceSingleParent
            self.supportsAllDrives = supportsAllDrives
            self.supportsTeamDrives = supportsTeamDrives
        }
    }
}

extension GoogleDriveContracts.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DownloadFileIdQuery: Hashable, Sendable, Form.Coded {
        @Named("mimeType")
        public var mimeType: String?
        @Named("revisionId")
        public var revisionId: String?
        public var fields: String?

        public init(mimeType: String? = nil, revisionId: String? = nil, fields: String? = nil) {
            self.mimeType = mimeType
            self.revisionId = revisionId
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ModifyLabelsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifyLabels: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        @Named("labelModifications")
        public var labelModifications: [Google.Drive.LabelModification]?

        public init(kind: String? = nil, labelModifications: [Google.Drive.LabelModification]? = nil) {
            self.kind = kind
            self.labelModifications = labelModifications
        }
    }
}

extension GoogleDriveContracts.API.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct WatchQuery: Hashable, Sendable, Form.Coded {
        @Named("acknowledgeAbuse")
        public var acknowledgeAbuse: Bool?
        @Named("includeLabels")
        public var includeLabels: String?
        @Named("includePermissionsForView")
        public var includePermissionsForView: String?
        @Named("supportsAllDrives")
        public var supportsAllDrives: Bool?
        @Named("supportsTeamDrives")
        public var supportsTeamDrives: Bool?
        public var fields: String?

        public init(
            acknowledgeAbuse: Bool? = nil,
            includeLabels: String? = nil,
            includePermissionsForView: String? = nil,
            supportsAllDrives: Bool? = nil,
            supportsTeamDrives: Bool? = nil,
            fields: String? = nil
        ) {
            self.acknowledgeAbuse = acknowledgeAbuse
            self.includeLabels = includeLabels
            self.includePermissionsForView = includePermissionsForView
            self.supportsAllDrives = supportsAllDrives
            self.supportsTeamDrives = supportsTeamDrives
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Watch: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var expiration: Coder::Coder.Text<Int64>?
        public var id: String?
        public var kind: String?
        public var params: [String: String]?
        public var payload: Bool?
        @Named("resourceId")
        public var resourceId: String?
        @Named("resourceUri")
        public var resourceUri: String?
        public var token: String?
        public var type: String?

        public init(
            address: String? = nil,
            expiration: Coder::Coder.Text<Int64>? = nil,
            id: String? = nil,
            kind: String? = nil,
            params: [String: String]? = nil,
            payload: Bool? = nil,
            resourceId: String? = nil,
            resourceUri: String? = nil,
            token: String? = nil,
            type: String? = nil
        ) {
            self.address = address
            self.expiration = expiration
            self.id = id
            self.kind = kind
            self.params = params
            self.payload = payload
            self.resourceId = resourceId
            self.resourceUri = resourceUri
            self.token = token
            self.type = type
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Copy.ContentHints {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Thumbnail: Hashable, Sendable, JSON.Coded {
        public var image: IETF.RFC.`4648`.Base64.URL.Bytes?
        @Named("mimeType")
        public var mimeType: String?

        public init(image: IETF.RFC.`4648`.Base64.URL.Bytes? = nil, mimeType: String? = nil) {
            self.image = image
            self.mimeType = mimeType
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Copy.ImageMediaMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var altitude: Google.ProtocolBuffers.Floating?
        public var latitude: Google.ProtocolBuffers.Floating?
        public var longitude: Google.ProtocolBuffers.Floating?

        public init(altitude: Google.ProtocolBuffers.Floating? = nil, latitude: Google.ProtocolBuffers.Floating? = nil, longitude: Google.ProtocolBuffers.Floating? = nil) {
            self.altitude = altitude
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Copy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        @Named("canAcceptOwnership")
        public var canAcceptOwnership: Bool?
        @Named("canAccessViaGenAi")
        public var canAccessViaGenAi: Bool?
        @Named("canAddChildren")
        public var canAddChildren: Bool?
        @Named("canAddFolderFromAnotherDrive")
        public var canAddFolderFromAnotherDrive: Bool?
        @Named("canAddMyDriveParent")
        public var canAddMyDriveParent: Bool?
        @Named("canChangeCopyRequiresWriterPermission")
        public var canChangeCopyRequiresWriterPermission: Bool?
        @Named("canChangeItemDownloadRestriction")
        public var canChangeItemDownloadRestriction: Bool?
        @Named("canChangeSecurityUpdateEnabled")
        public var canChangeSecurityUpdateEnabled: Bool?
        @Named("canChangeViewersCanCopyContent")
        public var canChangeViewersCanCopyContent: Bool?
        @Named("canComment")
        public var canComment: Bool?
        @Named("canCopy")
        public var canCopy: Bool?
        @Named("canDelete")
        public var canDelete: Bool?
        @Named("canDeleteChildren")
        public var canDeleteChildren: Bool?
        @Named("canDisableInheritedPermissions")
        public var canDisableInheritedPermissions: Bool?
        @Named("canDownload")
        public var canDownload: Bool?
        @Named("canEdit")
        public var canEdit: Bool?
        @Named("canEnableInheritedPermissions")
        public var canEnableInheritedPermissions: Bool?
        @Named("canListChildren")
        public var canListChildren: Bool?
        @Named("canModifyContent")
        public var canModifyContent: Bool?
        @Named("canModifyContentRestriction")
        public var canModifyContentRestriction: Bool?
        @Named("canModifyEditorContentRestriction")
        public var canModifyEditorContentRestriction: Bool?
        @Named("canModifyLabels")
        public var canModifyLabels: Bool?
        @Named("canModifyOwnerContentRestriction")
        public var canModifyOwnerContentRestriction: Bool?
        @Named("canMoveChildrenOutOfDrive")
        public var canMoveChildrenOutOfDrive: Bool?
        @Named("canMoveChildrenOutOfTeamDrive")
        public var canMoveChildrenOutOfTeamDrive: Bool?
        @Named("canMoveChildrenWithinDrive")
        public var canMoveChildrenWithinDrive: Bool?
        @Named("canMoveChildrenWithinTeamDrive")
        public var canMoveChildrenWithinTeamDrive: Bool?
        @Named("canMoveItemIntoTeamDrive")
        public var canMoveItemIntoTeamDrive: Bool?
        @Named("canMoveItemOutOfDrive")
        public var canMoveItemOutOfDrive: Bool?
        @Named("canMoveItemOutOfTeamDrive")
        public var canMoveItemOutOfTeamDrive: Bool?
        @Named("canMoveItemWithinDrive")
        public var canMoveItemWithinDrive: Bool?
        @Named("canMoveItemWithinTeamDrive")
        public var canMoveItemWithinTeamDrive: Bool?
        @Named("canMoveTeamDriveItem")
        public var canMoveTeamDriveItem: Bool?
        @Named("canReadDrive")
        public var canReadDrive: Bool?
        @Named("canReadLabels")
        public var canReadLabels: Bool?
        @Named("canReadRevisions")
        public var canReadRevisions: Bool?
        @Named("canReadTeamDrive")
        public var canReadTeamDrive: Bool?
        @Named("canRemoveChildren")
        public var canRemoveChildren: Bool?
        @Named("canRemoveContentRestriction")
        public var canRemoveContentRestriction: Bool?
        @Named("canRemoveMyDriveParent")
        public var canRemoveMyDriveParent: Bool?
        @Named("canRename")
        public var canRename: Bool?
        @Named("canShare")
        public var canShare: Bool?
        @Named("canStartApproval")
        public var canStartApproval: Bool?
        @Named("canTrash")
        public var canTrash: Bool?
        @Named("canTrashChildren")
        public var canTrashChildren: Bool?
        @Named("canUntrash")
        public var canUntrash: Bool?

        public init(
            canAcceptOwnership: Bool? = nil,
            canAccessViaGenAi: Bool? = nil,
            canAddChildren: Bool? = nil,
            canAddFolderFromAnotherDrive: Bool? = nil,
            canAddMyDriveParent: Bool? = nil,
            canChangeCopyRequiresWriterPermission: Bool? = nil,
            canChangeItemDownloadRestriction: Bool? = nil,
            canChangeSecurityUpdateEnabled: Bool? = nil,
            canChangeViewersCanCopyContent: Bool? = nil,
            canComment: Bool? = nil,
            canCopy: Bool? = nil,
            canDelete: Bool? = nil,
            canDeleteChildren: Bool? = nil,
            canDisableInheritedPermissions: Bool? = nil,
            canDownload: Bool? = nil,
            canEdit: Bool? = nil,
            canEnableInheritedPermissions: Bool? = nil,
            canListChildren: Bool? = nil,
            canModifyContent: Bool? = nil,
            canModifyContentRestriction: Bool? = nil,
            canModifyEditorContentRestriction: Bool? = nil,
            canModifyLabels: Bool? = nil,
            canModifyOwnerContentRestriction: Bool? = nil,
            canMoveChildrenOutOfDrive: Bool? = nil,
            canMoveChildrenOutOfTeamDrive: Bool? = nil,
            canMoveChildrenWithinDrive: Bool? = nil,
            canMoveChildrenWithinTeamDrive: Bool? = nil,
            canMoveItemIntoTeamDrive: Bool? = nil,
            canMoveItemOutOfDrive: Bool? = nil,
            canMoveItemOutOfTeamDrive: Bool? = nil,
            canMoveItemWithinDrive: Bool? = nil,
            canMoveItemWithinTeamDrive: Bool? = nil,
            canMoveTeamDriveItem: Bool? = nil,
            canReadDrive: Bool? = nil,
            canReadLabels: Bool? = nil,
            canReadRevisions: Bool? = nil,
            canReadTeamDrive: Bool? = nil,
            canRemoveChildren: Bool? = nil,
            canRemoveContentRestriction: Bool? = nil,
            canRemoveMyDriveParent: Bool? = nil,
            canRename: Bool? = nil,
            canShare: Bool? = nil,
            canStartApproval: Bool? = nil,
            canTrash: Bool? = nil,
            canTrashChildren: Bool? = nil,
            canUntrash: Bool? = nil
        ) {
            self.canAcceptOwnership = canAcceptOwnership
            self.canAccessViaGenAi = canAccessViaGenAi
            self.canAddChildren = canAddChildren
            self.canAddFolderFromAnotherDrive = canAddFolderFromAnotherDrive
            self.canAddMyDriveParent = canAddMyDriveParent
            self.canChangeCopyRequiresWriterPermission = canChangeCopyRequiresWriterPermission
            self.canChangeItemDownloadRestriction = canChangeItemDownloadRestriction
            self.canChangeSecurityUpdateEnabled = canChangeSecurityUpdateEnabled
            self.canChangeViewersCanCopyContent = canChangeViewersCanCopyContent
            self.canComment = canComment
            self.canCopy = canCopy
            self.canDelete = canDelete
            self.canDeleteChildren = canDeleteChildren
            self.canDisableInheritedPermissions = canDisableInheritedPermissions
            self.canDownload = canDownload
            self.canEdit = canEdit
            self.canEnableInheritedPermissions = canEnableInheritedPermissions
            self.canListChildren = canListChildren
            self.canModifyContent = canModifyContent
            self.canModifyContentRestriction = canModifyContentRestriction
            self.canModifyEditorContentRestriction = canModifyEditorContentRestriction
            self.canModifyLabels = canModifyLabels
            self.canModifyOwnerContentRestriction = canModifyOwnerContentRestriction
            self.canMoveChildrenOutOfDrive = canMoveChildrenOutOfDrive
            self.canMoveChildrenOutOfTeamDrive = canMoveChildrenOutOfTeamDrive
            self.canMoveChildrenWithinDrive = canMoveChildrenWithinDrive
            self.canMoveChildrenWithinTeamDrive = canMoveChildrenWithinTeamDrive
            self.canMoveItemIntoTeamDrive = canMoveItemIntoTeamDrive
            self.canMoveItemOutOfDrive = canMoveItemOutOfDrive
            self.canMoveItemOutOfTeamDrive = canMoveItemOutOfTeamDrive
            self.canMoveItemWithinDrive = canMoveItemWithinDrive
            self.canMoveItemWithinTeamDrive = canMoveItemWithinTeamDrive
            self.canMoveTeamDriveItem = canMoveTeamDriveItem
            self.canReadDrive = canReadDrive
            self.canReadLabels = canReadLabels
            self.canReadRevisions = canReadRevisions
            self.canReadTeamDrive = canReadTeamDrive
            self.canRemoveChildren = canRemoveChildren
            self.canRemoveContentRestriction = canRemoveContentRestriction
            self.canRemoveMyDriveParent = canRemoveMyDriveParent
            self.canRename = canRename
            self.canShare = canShare
            self.canStartApproval = canStartApproval
            self.canTrash = canTrash
            self.canTrashChildren = canTrashChildren
            self.canUntrash = canUntrash
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Copy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentHints: Hashable, Sendable, JSON.Coded {
        @Named("indexableText")
        public var indexableText: String?
        public var thumbnail: GoogleDriveContracts.API.Files.Request.Copy.ContentHints.Thumbnail?

        public init(indexableText: String? = nil, thumbnail: GoogleDriveContracts.API.Files.Request.Copy.ContentHints.Thumbnail? = nil) {
            self.indexableText = indexableText
            self.thumbnail = thumbnail
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Copy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageMediaMetadata: Hashable, Sendable, JSON.Coded {
        public var aperture: Google.ProtocolBuffers.Floating?
        @Named("cameraMake")
        public var cameraMake: String?
        @Named("cameraModel")
        public var cameraModel: String?
        @Named("colorSpace")
        public var colorSpace: String?
        @Named("exposureBias")
        public var exposureBias: Google.ProtocolBuffers.Floating?
        @Named("exposureMode")
        public var exposureMode: String?
        @Named("exposureTime")
        public var exposureTime: Google.ProtocolBuffers.Floating?
        @Named("flashUsed")
        public var flashUsed: Bool?
        @Named("focalLength")
        public var focalLength: Google.ProtocolBuffers.Floating?
        public var height: Int32?
        @Named("isoSpeed")
        public var isoSpeed: Int32?
        public var lens: String?
        public var location: GoogleDriveContracts.API.Files.Request.Copy.ImageMediaMetadata.Location?
        @Named("maxApertureValue")
        public var maxApertureValue: Google.ProtocolBuffers.Floating?
        @Named("meteringMode")
        public var meteringMode: String?
        public var rotation: Int32?
        public var sensor: String?
        @Named("subjectDistance")
        public var subjectDistance: Int32?
        public var time: String?
        @Named("whiteBalance")
        public var whiteBalance: String?
        public var width: Int32?

        public init(
            aperture: Google.ProtocolBuffers.Floating? = nil,
            cameraMake: String? = nil,
            cameraModel: String? = nil,
            colorSpace: String? = nil,
            exposureBias: Google.ProtocolBuffers.Floating? = nil,
            exposureMode: String? = nil,
            exposureTime: Google.ProtocolBuffers.Floating? = nil,
            flashUsed: Bool? = nil,
            focalLength: Google.ProtocolBuffers.Floating? = nil,
            height: Int32? = nil,
            isoSpeed: Int32? = nil,
            lens: String? = nil,
            location: GoogleDriveContracts.API.Files.Request.Copy.ImageMediaMetadata.Location? = nil,
            maxApertureValue: Google.ProtocolBuffers.Floating? = nil,
            meteringMode: String? = nil,
            rotation: Int32? = nil,
            sensor: String? = nil,
            subjectDistance: Int32? = nil,
            time: String? = nil,
            whiteBalance: String? = nil,
            width: Int32? = nil
        ) {
            self.aperture = aperture
            self.cameraMake = cameraMake
            self.cameraModel = cameraModel
            self.colorSpace = colorSpace
            self.exposureBias = exposureBias
            self.exposureMode = exposureMode
            self.exposureTime = exposureTime
            self.flashUsed = flashUsed
            self.focalLength = focalLength
            self.height = height
            self.isoSpeed = isoSpeed
            self.lens = lens
            self.location = location
            self.maxApertureValue = maxApertureValue
            self.meteringMode = meteringMode
            self.rotation = rotation
            self.sensor = sensor
            self.subjectDistance = subjectDistance
            self.time = time
            self.whiteBalance = whiteBalance
            self.width = width
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Copy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelInfo: Hashable, Sendable, JSON.Coded {
        public var labels: [Google.Drive.Label]?

        public init(labels: [Google.Drive.Label]? = nil) {
            self.labels = labels
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Copy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkShareMetadata: Hashable, Sendable, JSON.Coded {
        @Named("securityUpdateEligible")
        public var securityUpdateEligible: Bool?
        @Named("securityUpdateEnabled")
        public var securityUpdateEnabled: Bool?

        public init(securityUpdateEligible: Bool? = nil, securityUpdateEnabled: Bool? = nil) {
            self.securityUpdateEligible = securityUpdateEligible
            self.securityUpdateEnabled = securityUpdateEnabled
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Copy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShortcutDetails: Hashable, Sendable, JSON.Coded {
        @Named("targetId")
        public var targetId: String?
        @Named("targetMimeType")
        public var targetMimeType: String?
        @Named("targetResourceKey")
        public var targetResourceKey: String?
        @Named("targetUrl")
        public var targetUrl: String?

        public init(targetId: String? = nil, targetMimeType: String? = nil, targetResourceKey: String? = nil, targetUrl: String? = nil) {
            self.targetId = targetId
            self.targetMimeType = targetMimeType
            self.targetResourceKey = targetResourceKey
            self.targetUrl = targetUrl
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Copy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMediaMetadata: Hashable, Sendable, JSON.Coded {
        @Named("durationMillis")
        public var durationMillis: Coder::Coder.Text<Int64>?
        public var height: Int32?
        public var width: Int32?

        public init(durationMillis: Coder::Coder.Text<Int64>? = nil, height: Int32? = nil, width: Int32? = nil) {
            self.durationMillis = durationMillis
            self.height = height
            self.width = width
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.ListQuery.Corpus {
    public var description: String { rawValue }
}

extension GoogleDriveContracts.API.Files.Request.ListQuery {
    public enum Corpus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case domain
        case user
    }
}

extension GoogleDriveContracts.API.Files.Request.Create.ContentHints {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Thumbnail: Hashable, Sendable, JSON.Coded {
        public var image: IETF.RFC.`4648`.Base64.URL.Bytes?
        @Named("mimeType")
        public var mimeType: String?

        public init(image: IETF.RFC.`4648`.Base64.URL.Bytes? = nil, mimeType: String? = nil) {
            self.image = image
            self.mimeType = mimeType
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Create.ImageMediaMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var altitude: Google.ProtocolBuffers.Floating?
        public var latitude: Google.ProtocolBuffers.Floating?
        public var longitude: Google.ProtocolBuffers.Floating?

        public init(altitude: Google.ProtocolBuffers.Floating? = nil, latitude: Google.ProtocolBuffers.Floating? = nil, longitude: Google.ProtocolBuffers.Floating? = nil) {
            self.altitude = altitude
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        @Named("canAcceptOwnership")
        public var canAcceptOwnership: Bool?
        @Named("canAccessViaGenAi")
        public var canAccessViaGenAi: Bool?
        @Named("canAddChildren")
        public var canAddChildren: Bool?
        @Named("canAddFolderFromAnotherDrive")
        public var canAddFolderFromAnotherDrive: Bool?
        @Named("canAddMyDriveParent")
        public var canAddMyDriveParent: Bool?
        @Named("canChangeCopyRequiresWriterPermission")
        public var canChangeCopyRequiresWriterPermission: Bool?
        @Named("canChangeItemDownloadRestriction")
        public var canChangeItemDownloadRestriction: Bool?
        @Named("canChangeSecurityUpdateEnabled")
        public var canChangeSecurityUpdateEnabled: Bool?
        @Named("canChangeViewersCanCopyContent")
        public var canChangeViewersCanCopyContent: Bool?
        @Named("canComment")
        public var canComment: Bool?
        @Named("canCopy")
        public var canCopy: Bool?
        @Named("canDelete")
        public var canDelete: Bool?
        @Named("canDeleteChildren")
        public var canDeleteChildren: Bool?
        @Named("canDisableInheritedPermissions")
        public var canDisableInheritedPermissions: Bool?
        @Named("canDownload")
        public var canDownload: Bool?
        @Named("canEdit")
        public var canEdit: Bool?
        @Named("canEnableInheritedPermissions")
        public var canEnableInheritedPermissions: Bool?
        @Named("canListChildren")
        public var canListChildren: Bool?
        @Named("canModifyContent")
        public var canModifyContent: Bool?
        @Named("canModifyContentRestriction")
        public var canModifyContentRestriction: Bool?
        @Named("canModifyEditorContentRestriction")
        public var canModifyEditorContentRestriction: Bool?
        @Named("canModifyLabels")
        public var canModifyLabels: Bool?
        @Named("canModifyOwnerContentRestriction")
        public var canModifyOwnerContentRestriction: Bool?
        @Named("canMoveChildrenOutOfDrive")
        public var canMoveChildrenOutOfDrive: Bool?
        @Named("canMoveChildrenOutOfTeamDrive")
        public var canMoveChildrenOutOfTeamDrive: Bool?
        @Named("canMoveChildrenWithinDrive")
        public var canMoveChildrenWithinDrive: Bool?
        @Named("canMoveChildrenWithinTeamDrive")
        public var canMoveChildrenWithinTeamDrive: Bool?
        @Named("canMoveItemIntoTeamDrive")
        public var canMoveItemIntoTeamDrive: Bool?
        @Named("canMoveItemOutOfDrive")
        public var canMoveItemOutOfDrive: Bool?
        @Named("canMoveItemOutOfTeamDrive")
        public var canMoveItemOutOfTeamDrive: Bool?
        @Named("canMoveItemWithinDrive")
        public var canMoveItemWithinDrive: Bool?
        @Named("canMoveItemWithinTeamDrive")
        public var canMoveItemWithinTeamDrive: Bool?
        @Named("canMoveTeamDriveItem")
        public var canMoveTeamDriveItem: Bool?
        @Named("canReadDrive")
        public var canReadDrive: Bool?
        @Named("canReadLabels")
        public var canReadLabels: Bool?
        @Named("canReadRevisions")
        public var canReadRevisions: Bool?
        @Named("canReadTeamDrive")
        public var canReadTeamDrive: Bool?
        @Named("canRemoveChildren")
        public var canRemoveChildren: Bool?
        @Named("canRemoveContentRestriction")
        public var canRemoveContentRestriction: Bool?
        @Named("canRemoveMyDriveParent")
        public var canRemoveMyDriveParent: Bool?
        @Named("canRename")
        public var canRename: Bool?
        @Named("canShare")
        public var canShare: Bool?
        @Named("canStartApproval")
        public var canStartApproval: Bool?
        @Named("canTrash")
        public var canTrash: Bool?
        @Named("canTrashChildren")
        public var canTrashChildren: Bool?
        @Named("canUntrash")
        public var canUntrash: Bool?

        public init(
            canAcceptOwnership: Bool? = nil,
            canAccessViaGenAi: Bool? = nil,
            canAddChildren: Bool? = nil,
            canAddFolderFromAnotherDrive: Bool? = nil,
            canAddMyDriveParent: Bool? = nil,
            canChangeCopyRequiresWriterPermission: Bool? = nil,
            canChangeItemDownloadRestriction: Bool? = nil,
            canChangeSecurityUpdateEnabled: Bool? = nil,
            canChangeViewersCanCopyContent: Bool? = nil,
            canComment: Bool? = nil,
            canCopy: Bool? = nil,
            canDelete: Bool? = nil,
            canDeleteChildren: Bool? = nil,
            canDisableInheritedPermissions: Bool? = nil,
            canDownload: Bool? = nil,
            canEdit: Bool? = nil,
            canEnableInheritedPermissions: Bool? = nil,
            canListChildren: Bool? = nil,
            canModifyContent: Bool? = nil,
            canModifyContentRestriction: Bool? = nil,
            canModifyEditorContentRestriction: Bool? = nil,
            canModifyLabels: Bool? = nil,
            canModifyOwnerContentRestriction: Bool? = nil,
            canMoveChildrenOutOfDrive: Bool? = nil,
            canMoveChildrenOutOfTeamDrive: Bool? = nil,
            canMoveChildrenWithinDrive: Bool? = nil,
            canMoveChildrenWithinTeamDrive: Bool? = nil,
            canMoveItemIntoTeamDrive: Bool? = nil,
            canMoveItemOutOfDrive: Bool? = nil,
            canMoveItemOutOfTeamDrive: Bool? = nil,
            canMoveItemWithinDrive: Bool? = nil,
            canMoveItemWithinTeamDrive: Bool? = nil,
            canMoveTeamDriveItem: Bool? = nil,
            canReadDrive: Bool? = nil,
            canReadLabels: Bool? = nil,
            canReadRevisions: Bool? = nil,
            canReadTeamDrive: Bool? = nil,
            canRemoveChildren: Bool? = nil,
            canRemoveContentRestriction: Bool? = nil,
            canRemoveMyDriveParent: Bool? = nil,
            canRename: Bool? = nil,
            canShare: Bool? = nil,
            canStartApproval: Bool? = nil,
            canTrash: Bool? = nil,
            canTrashChildren: Bool? = nil,
            canUntrash: Bool? = nil
        ) {
            self.canAcceptOwnership = canAcceptOwnership
            self.canAccessViaGenAi = canAccessViaGenAi
            self.canAddChildren = canAddChildren
            self.canAddFolderFromAnotherDrive = canAddFolderFromAnotherDrive
            self.canAddMyDriveParent = canAddMyDriveParent
            self.canChangeCopyRequiresWriterPermission = canChangeCopyRequiresWriterPermission
            self.canChangeItemDownloadRestriction = canChangeItemDownloadRestriction
            self.canChangeSecurityUpdateEnabled = canChangeSecurityUpdateEnabled
            self.canChangeViewersCanCopyContent = canChangeViewersCanCopyContent
            self.canComment = canComment
            self.canCopy = canCopy
            self.canDelete = canDelete
            self.canDeleteChildren = canDeleteChildren
            self.canDisableInheritedPermissions = canDisableInheritedPermissions
            self.canDownload = canDownload
            self.canEdit = canEdit
            self.canEnableInheritedPermissions = canEnableInheritedPermissions
            self.canListChildren = canListChildren
            self.canModifyContent = canModifyContent
            self.canModifyContentRestriction = canModifyContentRestriction
            self.canModifyEditorContentRestriction = canModifyEditorContentRestriction
            self.canModifyLabels = canModifyLabels
            self.canModifyOwnerContentRestriction = canModifyOwnerContentRestriction
            self.canMoveChildrenOutOfDrive = canMoveChildrenOutOfDrive
            self.canMoveChildrenOutOfTeamDrive = canMoveChildrenOutOfTeamDrive
            self.canMoveChildrenWithinDrive = canMoveChildrenWithinDrive
            self.canMoveChildrenWithinTeamDrive = canMoveChildrenWithinTeamDrive
            self.canMoveItemIntoTeamDrive = canMoveItemIntoTeamDrive
            self.canMoveItemOutOfDrive = canMoveItemOutOfDrive
            self.canMoveItemOutOfTeamDrive = canMoveItemOutOfTeamDrive
            self.canMoveItemWithinDrive = canMoveItemWithinDrive
            self.canMoveItemWithinTeamDrive = canMoveItemWithinTeamDrive
            self.canMoveTeamDriveItem = canMoveTeamDriveItem
            self.canReadDrive = canReadDrive
            self.canReadLabels = canReadLabels
            self.canReadRevisions = canReadRevisions
            self.canReadTeamDrive = canReadTeamDrive
            self.canRemoveChildren = canRemoveChildren
            self.canRemoveContentRestriction = canRemoveContentRestriction
            self.canRemoveMyDriveParent = canRemoveMyDriveParent
            self.canRename = canRename
            self.canShare = canShare
            self.canStartApproval = canStartApproval
            self.canTrash = canTrash
            self.canTrashChildren = canTrashChildren
            self.canUntrash = canUntrash
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentHints: Hashable, Sendable, JSON.Coded {
        @Named("indexableText")
        public var indexableText: String?
        public var thumbnail: GoogleDriveContracts.API.Files.Request.Create.ContentHints.Thumbnail?

        public init(indexableText: String? = nil, thumbnail: GoogleDriveContracts.API.Files.Request.Create.ContentHints.Thumbnail? = nil) {
            self.indexableText = indexableText
            self.thumbnail = thumbnail
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageMediaMetadata: Hashable, Sendable, JSON.Coded {
        public var aperture: Google.ProtocolBuffers.Floating?
        @Named("cameraMake")
        public var cameraMake: String?
        @Named("cameraModel")
        public var cameraModel: String?
        @Named("colorSpace")
        public var colorSpace: String?
        @Named("exposureBias")
        public var exposureBias: Google.ProtocolBuffers.Floating?
        @Named("exposureMode")
        public var exposureMode: String?
        @Named("exposureTime")
        public var exposureTime: Google.ProtocolBuffers.Floating?
        @Named("flashUsed")
        public var flashUsed: Bool?
        @Named("focalLength")
        public var focalLength: Google.ProtocolBuffers.Floating?
        public var height: Int32?
        @Named("isoSpeed")
        public var isoSpeed: Int32?
        public var lens: String?
        public var location: GoogleDriveContracts.API.Files.Request.Create.ImageMediaMetadata.Location?
        @Named("maxApertureValue")
        public var maxApertureValue: Google.ProtocolBuffers.Floating?
        @Named("meteringMode")
        public var meteringMode: String?
        public var rotation: Int32?
        public var sensor: String?
        @Named("subjectDistance")
        public var subjectDistance: Int32?
        public var time: String?
        @Named("whiteBalance")
        public var whiteBalance: String?
        public var width: Int32?

        public init(
            aperture: Google.ProtocolBuffers.Floating? = nil,
            cameraMake: String? = nil,
            cameraModel: String? = nil,
            colorSpace: String? = nil,
            exposureBias: Google.ProtocolBuffers.Floating? = nil,
            exposureMode: String? = nil,
            exposureTime: Google.ProtocolBuffers.Floating? = nil,
            flashUsed: Bool? = nil,
            focalLength: Google.ProtocolBuffers.Floating? = nil,
            height: Int32? = nil,
            isoSpeed: Int32? = nil,
            lens: String? = nil,
            location: GoogleDriveContracts.API.Files.Request.Create.ImageMediaMetadata.Location? = nil,
            maxApertureValue: Google.ProtocolBuffers.Floating? = nil,
            meteringMode: String? = nil,
            rotation: Int32? = nil,
            sensor: String? = nil,
            subjectDistance: Int32? = nil,
            time: String? = nil,
            whiteBalance: String? = nil,
            width: Int32? = nil
        ) {
            self.aperture = aperture
            self.cameraMake = cameraMake
            self.cameraModel = cameraModel
            self.colorSpace = colorSpace
            self.exposureBias = exposureBias
            self.exposureMode = exposureMode
            self.exposureTime = exposureTime
            self.flashUsed = flashUsed
            self.focalLength = focalLength
            self.height = height
            self.isoSpeed = isoSpeed
            self.lens = lens
            self.location = location
            self.maxApertureValue = maxApertureValue
            self.meteringMode = meteringMode
            self.rotation = rotation
            self.sensor = sensor
            self.subjectDistance = subjectDistance
            self.time = time
            self.whiteBalance = whiteBalance
            self.width = width
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelInfo: Hashable, Sendable, JSON.Coded {
        public var labels: [Google.Drive.Label]?

        public init(labels: [Google.Drive.Label]? = nil) {
            self.labels = labels
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkShareMetadata: Hashable, Sendable, JSON.Coded {
        @Named("securityUpdateEligible")
        public var securityUpdateEligible: Bool?
        @Named("securityUpdateEnabled")
        public var securityUpdateEnabled: Bool?

        public init(securityUpdateEligible: Bool? = nil, securityUpdateEnabled: Bool? = nil) {
            self.securityUpdateEligible = securityUpdateEligible
            self.securityUpdateEnabled = securityUpdateEnabled
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShortcutDetails: Hashable, Sendable, JSON.Coded {
        @Named("targetId")
        public var targetId: String?
        @Named("targetMimeType")
        public var targetMimeType: String?
        @Named("targetResourceKey")
        public var targetResourceKey: String?
        @Named("targetUrl")
        public var targetUrl: String?

        public init(targetId: String? = nil, targetMimeType: String? = nil, targetResourceKey: String? = nil, targetUrl: String? = nil) {
            self.targetId = targetId
            self.targetMimeType = targetMimeType
            self.targetResourceKey = targetResourceKey
            self.targetUrl = targetUrl
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMediaMetadata: Hashable, Sendable, JSON.Coded {
        @Named("durationMillis")
        public var durationMillis: Coder::Coder.Text<Int64>?
        public var height: Int32?
        public var width: Int32?

        public init(durationMillis: Coder::Coder.Text<Int64>? = nil, height: Int32? = nil, width: Int32? = nil) {
            self.durationMillis = durationMillis
            self.height = height
            self.width = width
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Update.ContentHints {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Thumbnail: Hashable, Sendable, JSON.Coded {
        public var image: IETF.RFC.`4648`.Base64.URL.Bytes?
        @Named("mimeType")
        public var mimeType: String?

        public init(image: IETF.RFC.`4648`.Base64.URL.Bytes? = nil, mimeType: String? = nil) {
            self.image = image
            self.mimeType = mimeType
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Update.ImageMediaMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var altitude: Google.ProtocolBuffers.Floating?
        public var latitude: Google.ProtocolBuffers.Floating?
        public var longitude: Google.ProtocolBuffers.Floating?

        public init(altitude: Google.ProtocolBuffers.Floating? = nil, latitude: Google.ProtocolBuffers.Floating? = nil, longitude: Google.ProtocolBuffers.Floating? = nil) {
            self.altitude = altitude
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        @Named("canAcceptOwnership")
        public var canAcceptOwnership: Bool?
        @Named("canAccessViaGenAi")
        public var canAccessViaGenAi: Bool?
        @Named("canAddChildren")
        public var canAddChildren: Bool?
        @Named("canAddFolderFromAnotherDrive")
        public var canAddFolderFromAnotherDrive: Bool?
        @Named("canAddMyDriveParent")
        public var canAddMyDriveParent: Bool?
        @Named("canChangeCopyRequiresWriterPermission")
        public var canChangeCopyRequiresWriterPermission: Bool?
        @Named("canChangeItemDownloadRestriction")
        public var canChangeItemDownloadRestriction: Bool?
        @Named("canChangeSecurityUpdateEnabled")
        public var canChangeSecurityUpdateEnabled: Bool?
        @Named("canChangeViewersCanCopyContent")
        public var canChangeViewersCanCopyContent: Bool?
        @Named("canComment")
        public var canComment: Bool?
        @Named("canCopy")
        public var canCopy: Bool?
        @Named("canDelete")
        public var canDelete: Bool?
        @Named("canDeleteChildren")
        public var canDeleteChildren: Bool?
        @Named("canDisableInheritedPermissions")
        public var canDisableInheritedPermissions: Bool?
        @Named("canDownload")
        public var canDownload: Bool?
        @Named("canEdit")
        public var canEdit: Bool?
        @Named("canEnableInheritedPermissions")
        public var canEnableInheritedPermissions: Bool?
        @Named("canListChildren")
        public var canListChildren: Bool?
        @Named("canModifyContent")
        public var canModifyContent: Bool?
        @Named("canModifyContentRestriction")
        public var canModifyContentRestriction: Bool?
        @Named("canModifyEditorContentRestriction")
        public var canModifyEditorContentRestriction: Bool?
        @Named("canModifyLabels")
        public var canModifyLabels: Bool?
        @Named("canModifyOwnerContentRestriction")
        public var canModifyOwnerContentRestriction: Bool?
        @Named("canMoveChildrenOutOfDrive")
        public var canMoveChildrenOutOfDrive: Bool?
        @Named("canMoveChildrenOutOfTeamDrive")
        public var canMoveChildrenOutOfTeamDrive: Bool?
        @Named("canMoveChildrenWithinDrive")
        public var canMoveChildrenWithinDrive: Bool?
        @Named("canMoveChildrenWithinTeamDrive")
        public var canMoveChildrenWithinTeamDrive: Bool?
        @Named("canMoveItemIntoTeamDrive")
        public var canMoveItemIntoTeamDrive: Bool?
        @Named("canMoveItemOutOfDrive")
        public var canMoveItemOutOfDrive: Bool?
        @Named("canMoveItemOutOfTeamDrive")
        public var canMoveItemOutOfTeamDrive: Bool?
        @Named("canMoveItemWithinDrive")
        public var canMoveItemWithinDrive: Bool?
        @Named("canMoveItemWithinTeamDrive")
        public var canMoveItemWithinTeamDrive: Bool?
        @Named("canMoveTeamDriveItem")
        public var canMoveTeamDriveItem: Bool?
        @Named("canReadDrive")
        public var canReadDrive: Bool?
        @Named("canReadLabels")
        public var canReadLabels: Bool?
        @Named("canReadRevisions")
        public var canReadRevisions: Bool?
        @Named("canReadTeamDrive")
        public var canReadTeamDrive: Bool?
        @Named("canRemoveChildren")
        public var canRemoveChildren: Bool?
        @Named("canRemoveContentRestriction")
        public var canRemoveContentRestriction: Bool?
        @Named("canRemoveMyDriveParent")
        public var canRemoveMyDriveParent: Bool?
        @Named("canRename")
        public var canRename: Bool?
        @Named("canShare")
        public var canShare: Bool?
        @Named("canStartApproval")
        public var canStartApproval: Bool?
        @Named("canTrash")
        public var canTrash: Bool?
        @Named("canTrashChildren")
        public var canTrashChildren: Bool?
        @Named("canUntrash")
        public var canUntrash: Bool?

        public init(
            canAcceptOwnership: Bool? = nil,
            canAccessViaGenAi: Bool? = nil,
            canAddChildren: Bool? = nil,
            canAddFolderFromAnotherDrive: Bool? = nil,
            canAddMyDriveParent: Bool? = nil,
            canChangeCopyRequiresWriterPermission: Bool? = nil,
            canChangeItemDownloadRestriction: Bool? = nil,
            canChangeSecurityUpdateEnabled: Bool? = nil,
            canChangeViewersCanCopyContent: Bool? = nil,
            canComment: Bool? = nil,
            canCopy: Bool? = nil,
            canDelete: Bool? = nil,
            canDeleteChildren: Bool? = nil,
            canDisableInheritedPermissions: Bool? = nil,
            canDownload: Bool? = nil,
            canEdit: Bool? = nil,
            canEnableInheritedPermissions: Bool? = nil,
            canListChildren: Bool? = nil,
            canModifyContent: Bool? = nil,
            canModifyContentRestriction: Bool? = nil,
            canModifyEditorContentRestriction: Bool? = nil,
            canModifyLabels: Bool? = nil,
            canModifyOwnerContentRestriction: Bool? = nil,
            canMoveChildrenOutOfDrive: Bool? = nil,
            canMoveChildrenOutOfTeamDrive: Bool? = nil,
            canMoveChildrenWithinDrive: Bool? = nil,
            canMoveChildrenWithinTeamDrive: Bool? = nil,
            canMoveItemIntoTeamDrive: Bool? = nil,
            canMoveItemOutOfDrive: Bool? = nil,
            canMoveItemOutOfTeamDrive: Bool? = nil,
            canMoveItemWithinDrive: Bool? = nil,
            canMoveItemWithinTeamDrive: Bool? = nil,
            canMoveTeamDriveItem: Bool? = nil,
            canReadDrive: Bool? = nil,
            canReadLabels: Bool? = nil,
            canReadRevisions: Bool? = nil,
            canReadTeamDrive: Bool? = nil,
            canRemoveChildren: Bool? = nil,
            canRemoveContentRestriction: Bool? = nil,
            canRemoveMyDriveParent: Bool? = nil,
            canRename: Bool? = nil,
            canShare: Bool? = nil,
            canStartApproval: Bool? = nil,
            canTrash: Bool? = nil,
            canTrashChildren: Bool? = nil,
            canUntrash: Bool? = nil
        ) {
            self.canAcceptOwnership = canAcceptOwnership
            self.canAccessViaGenAi = canAccessViaGenAi
            self.canAddChildren = canAddChildren
            self.canAddFolderFromAnotherDrive = canAddFolderFromAnotherDrive
            self.canAddMyDriveParent = canAddMyDriveParent
            self.canChangeCopyRequiresWriterPermission = canChangeCopyRequiresWriterPermission
            self.canChangeItemDownloadRestriction = canChangeItemDownloadRestriction
            self.canChangeSecurityUpdateEnabled = canChangeSecurityUpdateEnabled
            self.canChangeViewersCanCopyContent = canChangeViewersCanCopyContent
            self.canComment = canComment
            self.canCopy = canCopy
            self.canDelete = canDelete
            self.canDeleteChildren = canDeleteChildren
            self.canDisableInheritedPermissions = canDisableInheritedPermissions
            self.canDownload = canDownload
            self.canEdit = canEdit
            self.canEnableInheritedPermissions = canEnableInheritedPermissions
            self.canListChildren = canListChildren
            self.canModifyContent = canModifyContent
            self.canModifyContentRestriction = canModifyContentRestriction
            self.canModifyEditorContentRestriction = canModifyEditorContentRestriction
            self.canModifyLabels = canModifyLabels
            self.canModifyOwnerContentRestriction = canModifyOwnerContentRestriction
            self.canMoveChildrenOutOfDrive = canMoveChildrenOutOfDrive
            self.canMoveChildrenOutOfTeamDrive = canMoveChildrenOutOfTeamDrive
            self.canMoveChildrenWithinDrive = canMoveChildrenWithinDrive
            self.canMoveChildrenWithinTeamDrive = canMoveChildrenWithinTeamDrive
            self.canMoveItemIntoTeamDrive = canMoveItemIntoTeamDrive
            self.canMoveItemOutOfDrive = canMoveItemOutOfDrive
            self.canMoveItemOutOfTeamDrive = canMoveItemOutOfTeamDrive
            self.canMoveItemWithinDrive = canMoveItemWithinDrive
            self.canMoveItemWithinTeamDrive = canMoveItemWithinTeamDrive
            self.canMoveTeamDriveItem = canMoveTeamDriveItem
            self.canReadDrive = canReadDrive
            self.canReadLabels = canReadLabels
            self.canReadRevisions = canReadRevisions
            self.canReadTeamDrive = canReadTeamDrive
            self.canRemoveChildren = canRemoveChildren
            self.canRemoveContentRestriction = canRemoveContentRestriction
            self.canRemoveMyDriveParent = canRemoveMyDriveParent
            self.canRename = canRename
            self.canShare = canShare
            self.canStartApproval = canStartApproval
            self.canTrash = canTrash
            self.canTrashChildren = canTrashChildren
            self.canUntrash = canUntrash
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentHints: Hashable, Sendable, JSON.Coded {
        @Named("indexableText")
        public var indexableText: String?
        public var thumbnail: GoogleDriveContracts.API.Files.Request.Update.ContentHints.Thumbnail?

        public init(indexableText: String? = nil, thumbnail: GoogleDriveContracts.API.Files.Request.Update.ContentHints.Thumbnail? = nil) {
            self.indexableText = indexableText
            self.thumbnail = thumbnail
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageMediaMetadata: Hashable, Sendable, JSON.Coded {
        public var aperture: Google.ProtocolBuffers.Floating?
        @Named("cameraMake")
        public var cameraMake: String?
        @Named("cameraModel")
        public var cameraModel: String?
        @Named("colorSpace")
        public var colorSpace: String?
        @Named("exposureBias")
        public var exposureBias: Google.ProtocolBuffers.Floating?
        @Named("exposureMode")
        public var exposureMode: String?
        @Named("exposureTime")
        public var exposureTime: Google.ProtocolBuffers.Floating?
        @Named("flashUsed")
        public var flashUsed: Bool?
        @Named("focalLength")
        public var focalLength: Google.ProtocolBuffers.Floating?
        public var height: Int32?
        @Named("isoSpeed")
        public var isoSpeed: Int32?
        public var lens: String?
        public var location: GoogleDriveContracts.API.Files.Request.Update.ImageMediaMetadata.Location?
        @Named("maxApertureValue")
        public var maxApertureValue: Google.ProtocolBuffers.Floating?
        @Named("meteringMode")
        public var meteringMode: String?
        public var rotation: Int32?
        public var sensor: String?
        @Named("subjectDistance")
        public var subjectDistance: Int32?
        public var time: String?
        @Named("whiteBalance")
        public var whiteBalance: String?
        public var width: Int32?

        public init(
            aperture: Google.ProtocolBuffers.Floating? = nil,
            cameraMake: String? = nil,
            cameraModel: String? = nil,
            colorSpace: String? = nil,
            exposureBias: Google.ProtocolBuffers.Floating? = nil,
            exposureMode: String? = nil,
            exposureTime: Google.ProtocolBuffers.Floating? = nil,
            flashUsed: Bool? = nil,
            focalLength: Google.ProtocolBuffers.Floating? = nil,
            height: Int32? = nil,
            isoSpeed: Int32? = nil,
            lens: String? = nil,
            location: GoogleDriveContracts.API.Files.Request.Update.ImageMediaMetadata.Location? = nil,
            maxApertureValue: Google.ProtocolBuffers.Floating? = nil,
            meteringMode: String? = nil,
            rotation: Int32? = nil,
            sensor: String? = nil,
            subjectDistance: Int32? = nil,
            time: String? = nil,
            whiteBalance: String? = nil,
            width: Int32? = nil
        ) {
            self.aperture = aperture
            self.cameraMake = cameraMake
            self.cameraModel = cameraModel
            self.colorSpace = colorSpace
            self.exposureBias = exposureBias
            self.exposureMode = exposureMode
            self.exposureTime = exposureTime
            self.flashUsed = flashUsed
            self.focalLength = focalLength
            self.height = height
            self.isoSpeed = isoSpeed
            self.lens = lens
            self.location = location
            self.maxApertureValue = maxApertureValue
            self.meteringMode = meteringMode
            self.rotation = rotation
            self.sensor = sensor
            self.subjectDistance = subjectDistance
            self.time = time
            self.whiteBalance = whiteBalance
            self.width = width
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelInfo: Hashable, Sendable, JSON.Coded {
        public var labels: [Google.Drive.Label]?

        public init(labels: [Google.Drive.Label]? = nil) {
            self.labels = labels
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkShareMetadata: Hashable, Sendable, JSON.Coded {
        @Named("securityUpdateEligible")
        public var securityUpdateEligible: Bool?
        @Named("securityUpdateEnabled")
        public var securityUpdateEnabled: Bool?

        public init(securityUpdateEligible: Bool? = nil, securityUpdateEnabled: Bool? = nil) {
            self.securityUpdateEligible = securityUpdateEligible
            self.securityUpdateEnabled = securityUpdateEnabled
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShortcutDetails: Hashable, Sendable, JSON.Coded {
        @Named("targetId")
        public var targetId: String?
        @Named("targetMimeType")
        public var targetMimeType: String?
        @Named("targetResourceKey")
        public var targetResourceKey: String?
        @Named("targetUrl")
        public var targetUrl: String?

        public init(targetId: String? = nil, targetMimeType: String? = nil, targetResourceKey: String? = nil, targetUrl: String? = nil) {
            self.targetId = targetId
            self.targetMimeType = targetMimeType
            self.targetResourceKey = targetResourceKey
            self.targetUrl = targetUrl
        }
    }
}

extension GoogleDriveContracts.API.Files.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMediaMetadata: Hashable, Sendable, JSON.Coded {
        @Named("durationMillis")
        public var durationMillis: Coder::Coder.Text<Int64>?
        public var height: Int32?
        public var width: Int32?

        public init(durationMillis: Coder::Coder.Text<Int64>? = nil, height: Int32? = nil, width: Int32? = nil) {
            self.durationMillis = durationMillis
            self.height = height
            self.width = width
        }
    }
}
