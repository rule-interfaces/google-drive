import Coder_Macros
public import Form
public import Form_Macros
public import Google_Drive_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleDriveContracts.API.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accessproposals: Accessproposals.Interface, Sendable {
        public protocol Interface {
            func resolve(fileId: String, proposalId: String, _ request: GoogleDriveContracts.API.Files.Accessproposals.Request.Resolve) async throws(Google.Drive.Failure)
            func get(fileId: String, proposalId: String, _ query: GoogleDriveContracts.API.Files.Accessproposals.Request.GetQuery) async throws(Google.Drive.Failure) -> Google.Drive.AccessProposal
            func list(fileId: String, _ query: GoogleDriveContracts.API.Files.Accessproposals.Request.ListQuery) async throws(Google.Drive.Failure) -> Google.Drive.ListAccessProposalsResponse
        }
    }
}

extension GoogleDriveContracts.API.Files.Accessproposals: HTTP.Interface {}

extension GoogleDriveContracts.API.Files.Accessproposals.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files"
        \.fileId
        "accessproposals"
        \.proposalId
        HTTP.Query.form(GoogleDriveContracts.API.Files.Accessproposals.Request.GetQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Accessproposals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files"
        \.fileId
        "accessproposals"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Accessproposals.Request.ListQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Accessproposals.Resolve: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/files"
        \.fileId
        "accessproposals"
        HTTP.Segment.Value<String>(ending: ":resolve")
        HTTP.Body.json(GoogleDriveContracts.API.Files.Accessproposals.Request.Resolve.self)
    }
}

extension GoogleDriveContracts.API.Files.Accessproposals {
    public enum Request {}
}

extension GoogleDriveContracts.API.Files.Accessproposals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Accessproposals.Request {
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

extension GoogleDriveContracts.API.Files.Accessproposals.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resolve: Hashable, Sendable, JSON.Coded {
        public var action: GoogleDriveContracts.API.Files.Accessproposals.Request.Resolve.Action
        public var role: [String]?
        @Named("sendNotification")
        public var sendNotification: Bool?
        public var view: String?

        public init(action: GoogleDriveContracts.API.Files.Accessproposals.Request.Resolve.Action, role: [String]? = nil, sendNotification: Bool? = nil, view: String? = nil) {
            self.action = action
            self.role = role
            self.sendNotification = sendNotification
            self.view = view
        }
    }
}

extension GoogleDriveContracts.API.Files.Accessproposals.Request.Resolve.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTION_UNSPECIFIED": .actionUnspecified
            case "ACCEPT": .accept
            case "DENY": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .actionUnspecified: "ACTION_UNSPECIFIED"
        case .accept: "ACCEPT"
        case .deny: "DENY"
        case .other(let value): value
        }
    }
}

extension GoogleDriveContracts.API.Files.Accessproposals.Request.Resolve {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actionUnspecified
        case accept
        case deny
        case other(String)
    }
}
