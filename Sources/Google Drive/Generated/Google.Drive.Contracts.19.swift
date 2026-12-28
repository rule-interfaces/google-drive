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

extension GoogleDriveContracts.API.Changes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StartPageToken: StartPageToken.Interface, Sendable {
        public protocol Interface {
            func get(_ query: GoogleDriveContracts.API.Changes.StartPageToken.Request.GetQuery) async throws(Google.Drive.Failure) -> Google.Drive.StartPageToken
        }
    }
}

extension GoogleDriveContracts.API.Changes.StartPageToken: HTTP.Interface {}

extension GoogleDriveContracts.API.Changes.StartPageToken.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/changes/startPageToken"
        HTTP.Query.form(GoogleDriveContracts.API.Changes.StartPageToken.Request.GetQuery.self)
    }
}

extension GoogleDriveContracts.API.Changes.StartPageToken {
    public enum Request {}
}

extension GoogleDriveContracts.API.Changes.StartPageToken.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("driveId")
        public var driveId: String?
        @Named("supportsAllDrives")
        public var supportsAllDrives: Bool?
        @Named("supportsTeamDrives")
        public var supportsTeamDrives: Bool?
        @Named("teamDriveId")
        public var teamDriveId: String?
        public var fields: String?

        public init(driveId: String? = nil, supportsAllDrives: Bool? = nil, supportsTeamDrives: Bool? = nil, teamDriveId: String? = nil, fields: String? = nil) {
            self.driveId = driveId
            self.supportsAllDrives = supportsAllDrives
            self.supportsTeamDrives = supportsTeamDrives
            self.teamDriveId = teamDriveId
            self.fields = fields
        }
    }
}
