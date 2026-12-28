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
import JSON

extension GoogleDriveContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Changes: Changes.Interface, Sendable {
        public protocol Interface {
            var startPageToken: GoogleDriveContracts.API.Changes.StartPageToken { get }
            var watch: GoogleDriveContracts.API.Changes.Watch { get }
            func list(_ query: GoogleDriveContracts.API.Changes.Request.ListQuery) async throws(Google.Drive.Failure) -> Google.Drive.ChangeList
        }
    }
}

extension GoogleDriveContracts.API.Changes: HTTP.Interface {}

extension GoogleDriveContracts.API.Changes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/changes"
        HTTP.Query.form(GoogleDriveContracts.API.Changes.Request.ListQuery.self)
    }
}

extension GoogleDriveContracts.API.Changes {
    public enum Request {}
}

extension GoogleDriveContracts.API.Changes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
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
