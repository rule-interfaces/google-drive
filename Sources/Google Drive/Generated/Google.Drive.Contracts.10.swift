import Coder_Macros
public import Form
public import Form_Macros
public import Google_Drive_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension GoogleDriveContracts.API.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trash: Trash.Interface, Sendable {
        public protocol Interface {
            func empty(_ query: GoogleDriveContracts.API.Files.Trash.Request.EmptyQuery) async throws(Google.Drive.Failure)
        }
    }
}

extension GoogleDriveContracts.API.Files.Trash: HTTP.Interface {}

extension GoogleDriveContracts.API.Files.Trash.Empty: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "drive/v3/files/trash"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Trash.Request.EmptyQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Trash {
    public enum Request {}
}

extension GoogleDriveContracts.API.Files.Trash.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct EmptyQuery: Hashable, Sendable, Form.Coded {
        @Named("driveId")
        public var driveId: String?
        @Named("enforceSingleParent")
        public var enforceSingleParent: Bool?

        public init(driveId: String? = nil, enforceSingleParent: Bool? = nil) {
            self.driveId = driveId
            self.enforceSingleParent = enforceSingleParent
        }
    }
}
