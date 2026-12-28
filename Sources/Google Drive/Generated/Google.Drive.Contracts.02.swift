public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import Google_Drive_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension GoogleDriveContracts.API.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func media(
                fileId: String,
                _ query: GoogleDriveContracts.API.Files.Download.Request.MediaQuery,
                _ headers: GoogleDriveContracts.API.Files.Download.Request.MediaHeaders
            ) async throws(Google.Drive.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]>
        }
    }
}

extension GoogleDriveContracts.API.Files.Download: HTTP.Interface {}

extension GoogleDriveContracts.API.Files.Download.Media: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("drive/v3/files/generateCseToken", "drive/v3/files/generateIds")
        "drive/v3/files"
        \.fileId
        HTTP.Query.Pair("alt", "media")
        HTTP.Query.form(GoogleDriveContracts.API.Files.Download.Request.MediaQuery.self)
        HTTP.Header.record(GoogleDriveContracts.API.Files.Download.Request.MediaHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Octets>, Google.Drive.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Octets()), or: Google.Drive.Failure.refusal)
    }
}

extension GoogleDriveContracts.API.Files.Download {
    public enum Request {}
}

extension GoogleDriveContracts.API.Files.Download.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MediaQuery: Hashable, Sendable, Form.Coded {
        @Named("acknowledgeAbuse")
        public var acknowledgeAbuse: Bool?
        @Named("includeLabels")
        public var includeLabels: String?
        @Named("includePermissionsForView")
        public var includePermissionsForView: String?
        @Named("supportsAllDrives")
        public var supportsAllDrives: Bool?
        @Named("supportsTeamDrives")
        public var supportsTeamDrives: Bool?

        public init(acknowledgeAbuse: Bool? = nil, includeLabels: String? = nil, includePermissionsForView: String? = nil, supportsAllDrives: Bool? = nil, supportsTeamDrives: Bool? = nil) {
            self.acknowledgeAbuse = acknowledgeAbuse
            self.includeLabels = includeLabels
            self.includePermissionsForView = includePermissionsForView
            self.supportsAllDrives = supportsAllDrives
            self.supportsTeamDrives = supportsTeamDrives
        }
    }
}

extension GoogleDriveContracts.API.Files.Download.Request {
    public struct MediaHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleDriveContracts.API.Files.Download.Request.MediaHeaders {
    public static var names: [String] { ["Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(range: values.range)
    }

    public var values: Values { .init(range: range) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleDriveContracts.API.Files.Download.Request.MediaHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Range")
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}
