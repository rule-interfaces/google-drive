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
    public struct About: About.Interface, Sendable {
        public protocol Interface {
            func get(_ query: GoogleDriveContracts.API.About.Request.GetQuery) async throws(Google.Drive.Failure) -> Google.Drive.About
        }
    }
}

extension GoogleDriveContracts.API.About: HTTP.Interface {}

extension GoogleDriveContracts.API.About.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/about"
        HTTP.Query.form(GoogleDriveContracts.API.About.Request.GetQuery.self)
    }
}

extension GoogleDriveContracts.API.About {
    public enum Request {}
}

extension GoogleDriveContracts.API.About.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
