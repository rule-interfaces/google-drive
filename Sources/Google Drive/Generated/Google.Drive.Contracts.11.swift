public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import Google_Drive_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension GoogleDriveContracts.API.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func get(fileId: String, _ query: GoogleDriveContracts.API.Files.Export.Request.GetQuery) async throws(Google.Drive.Failure) -> [Byte]
        }
    }
}

extension GoogleDriveContracts.API.Files.Export: HTTP.Interface {}

extension GoogleDriveContracts.API.Files.Export.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files"
        \.fileId
        "export"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Export.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Google.Drive.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Google.Drive.Failure.refusal)
    }
}

extension GoogleDriveContracts.API.Files.Export {
    public enum Request {}
}

extension GoogleDriveContracts.API.Files.Export.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("mimeType")
        public var mimeType: String

        public init(mimeType: String) {
            self.mimeType = mimeType
        }
    }
}
