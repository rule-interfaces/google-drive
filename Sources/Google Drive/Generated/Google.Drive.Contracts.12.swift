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

extension GoogleDriveContracts.API.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GenerateCseToken: GenerateCseToken.Interface, Sendable {
        public protocol Interface {
            func get(_ query: GoogleDriveContracts.API.Files.GenerateCseToken.Request.GetQuery) async throws(Google.Drive.Failure) -> Google.Drive.GenerateCseTokenResponse
        }
    }
}

extension GoogleDriveContracts.API.Files.GenerateCseToken: HTTP.Interface {}

extension GoogleDriveContracts.API.Files.GenerateCseToken.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files/generateCseToken"
        HTTP.Query.form(GoogleDriveContracts.API.Files.GenerateCseToken.Request.GetQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.GenerateCseToken {
    public enum Request {}
}

extension GoogleDriveContracts.API.Files.GenerateCseToken.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("fileId")
        public var fileId: String?
        public var parent: String?
        public var fields: String?

        public init(fileId: String? = nil, parent: String? = nil, fields: String? = nil) {
            self.fileId = fileId
            self.parent = parent
            self.fields = fields
        }
    }
}
