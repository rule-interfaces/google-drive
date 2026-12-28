import Coder_Macros
public import Form
public import Form_Macros
public import Google_Drive_Types
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleDriveContracts.API.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func multipart(
                _ query: GoogleDriveContracts.API.Files.Upload.Request.MultipartQuery,
                _ request: HTTP.Body.Multipart.Related<Google.Drive.File>
            ) async throws(Google.Drive.Failure) -> Google.Drive.File
            func multipart(
                fileId: String,
                _ query: GoogleDriveContracts.API.Files.Upload.Request.MultipartFileIdQuery,
                _ request: HTTP.Body.Multipart.Related<Google.Drive.File>
            ) async throws(Google.Drive.Failure) -> Google.Drive.File
            func create(_ query: GoogleDriveContracts.API.Files.Upload.Request.CreateQuery, _ request: HTTP.Body.Media) async throws(Google.Drive.Failure) -> Google.Drive.File
            func update(fileId: String, _ query: GoogleDriveContracts.API.Files.Upload.Request.UpdateQuery, _ request: HTTP.Body.Media) async throws(Google.Drive.Failure) -> Google.Drive.File
        }
    }
}

extension GoogleDriveContracts.API.Files.Upload: HTTP.Interface {}

extension GoogleDriveContracts.API.Files.Upload.MultipartQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/drive/v3/files"
        HTTP.Query.Pair("uploadType", "multipart")
        HTTP.Query.form(GoogleDriveContracts.API.Files.Upload.Request.MultipartQuery.self)
        HTTP.Body.related(HTTP.Body.JSON(Google.Drive.File.coder))
    }
}

extension GoogleDriveContracts.API.Files.Upload.MultipartFileId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "upload/drive/v3/files"
        \.fileId
        HTTP.Query.Pair("uploadType", "multipart")
        HTTP.Query.form(GoogleDriveContracts.API.Files.Upload.Request.MultipartFileIdQuery.self)
        HTTP.Body.related(HTTP.Body.JSON(Google.Drive.File.coder))
    }
}

extension GoogleDriveContracts.API.Files.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/drive/v3/files"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleDriveContracts.API.Files.Upload.Request.CreateQuery.self)
        HTTP.Body.Media.Coder()
    }
}

extension GoogleDriveContracts.API.Files.Upload.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "upload/drive/v3/files"
        \.fileId
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleDriveContracts.API.Files.Upload.Request.UpdateQuery.self)
        HTTP.Body.Media.Coder()
    }
}

extension GoogleDriveContracts.API.Files.Upload {
    public enum Request {}
}

extension GoogleDriveContracts.API.Files.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MultipartQuery: Hashable, Sendable, Form.Coded {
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

extension GoogleDriveContracts.API.Files.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MultipartFileIdQuery: Hashable, Sendable, Form.Coded {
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

extension GoogleDriveContracts.API.Files.Upload.Request {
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

extension GoogleDriveContracts.API.Files.Upload.Request {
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
