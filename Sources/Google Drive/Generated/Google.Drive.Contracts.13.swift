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

extension GoogleDriveContracts.API.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GenerateIds: GenerateIds.Interface, Sendable {
        public protocol Interface {
            func get(_ query: GoogleDriveContracts.API.Files.GenerateIds.Request.GetQuery) async throws(Google.Drive.Failure) -> Google.Drive.GeneratedIds
        }
    }
}

extension GoogleDriveContracts.API.Files.GenerateIds: HTTP.Interface {}

extension GoogleDriveContracts.API.Files.GenerateIds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files/generateIds"
        HTTP.Query.form(GoogleDriveContracts.API.Files.GenerateIds.Request.GetQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.GenerateIds {
    public enum Request {}
}

extension GoogleDriveContracts.API.Files.GenerateIds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var count: Int32?
        public var space: String?
        public var type: String?
        public var fields: String?

        public init(count: Int32? = nil, space: String? = nil, type: String? = nil, fields: String? = nil) {
            self.count = count
            self.space = space
            self.type = type
            self.fields = fields
        }
    }
}
