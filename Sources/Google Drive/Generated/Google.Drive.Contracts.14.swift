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
    public struct ListLabels: ListLabels.Interface, Sendable {
        public protocol Interface {
            func get(fileId: String, _ query: GoogleDriveContracts.API.Files.ListLabels.Request.GetQuery) async throws(Google.Drive.Failure) -> Google.Drive.LabelList
        }
    }
}

extension GoogleDriveContracts.API.Files.ListLabels: HTTP.Interface {}

extension GoogleDriveContracts.API.Files.ListLabels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files"
        \.fileId
        "listLabels"
        HTTP.Query.form(GoogleDriveContracts.API.Files.ListLabels.Request.GetQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.ListLabels {
    public enum Request {}
}

extension GoogleDriveContracts.API.Files.ListLabels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(maxResults: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
