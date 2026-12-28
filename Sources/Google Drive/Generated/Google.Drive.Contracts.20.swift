public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_Drive_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleDriveContracts.API.Changes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: GoogleDriveContracts.API.Changes.Watch.Request.CreateQuery,
                _ request: GoogleDriveContracts.API.Changes.Watch.Request.Create
            ) async throws(Google.Drive.Failure) -> Google.Drive.Channel
        }
    }
}

extension GoogleDriveContracts.API.Changes.Watch: HTTP.Interface {}

extension GoogleDriveContracts.API.Changes.Watch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/changes/watch"
        HTTP.Query.form(GoogleDriveContracts.API.Changes.Watch.Request.CreateQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Changes.Watch.Request.Create.self)
    }
}

extension GoogleDriveContracts.API.Changes.Watch {
    public enum Request {}
}

extension GoogleDriveContracts.API.Changes.Watch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("pageToken")
        public var pageToken: String
        @Named("driveId")
        public var driveId: String?
        @Named("includeCorpusRemovals")
        public var includeCorpusRemovals: Bool?
        @Named("includeItemsFromAllDrives")
        public var includeItemsFromAllDrives: Bool?
        @Named("includeLabels")
        public var includeLabels: String?
        @Named("includePermissionsForView")
        public var includePermissionsForView: String?
        @Named("includeRemoved")
        public var includeRemoved: Bool?
        @Named("includeTeamDriveItems")
        public var includeTeamDriveItems: Bool?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("restrictToMyDrive")
        public var restrictToMyDrive: Bool?
        public var spaces: String?
        @Named("supportsAllDrives")
        public var supportsAllDrives: Bool?
        @Named("supportsTeamDrives")
        public var supportsTeamDrives: Bool?
        @Named("teamDriveId")
        public var teamDriveId: String?
        public var fields: String?

        public init(
            pageToken: String,
            driveId: String? = nil,
            includeCorpusRemovals: Bool? = nil,
            includeItemsFromAllDrives: Bool? = nil,
            includeLabels: String? = nil,
            includePermissionsForView: String? = nil,
            includeRemoved: Bool? = nil,
            includeTeamDriveItems: Bool? = nil,
            pageSize: Int32? = nil,
            restrictToMyDrive: Bool? = nil,
            spaces: String? = nil,
            supportsAllDrives: Bool? = nil,
            supportsTeamDrives: Bool? = nil,
            teamDriveId: String? = nil,
            fields: String? = nil
        ) {
            self.pageToken = pageToken
            self.driveId = driveId
            self.includeCorpusRemovals = includeCorpusRemovals
            self.includeItemsFromAllDrives = includeItemsFromAllDrives
            self.includeLabels = includeLabels
            self.includePermissionsForView = includePermissionsForView
            self.includeRemoved = includeRemoved
            self.includeTeamDriveItems = includeTeamDriveItems
            self.pageSize = pageSize
            self.restrictToMyDrive = restrictToMyDrive
            self.spaces = spaces
            self.supportsAllDrives = supportsAllDrives
            self.supportsTeamDrives = supportsTeamDrives
            self.teamDriveId = teamDriveId
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Changes.Watch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
