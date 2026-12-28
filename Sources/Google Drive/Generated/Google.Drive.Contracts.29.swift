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
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func get(name: String, _ query: GoogleDriveContracts.API.Operations.Request.GetQuery) async throws(Google.Drive.Failure) -> Google.Drive.Operation
        }
    }
}

extension GoogleDriveContracts.API.Operations: HTTP.Interface {}

extension GoogleDriveContracts.API.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/operations"
        \.name
        HTTP.Query.form(GoogleDriveContracts.API.Operations.Request.GetQuery.self)
    }
}

extension GoogleDriveContracts.API.Operations {
    public enum Request {}
}

extension GoogleDriveContracts.API.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
