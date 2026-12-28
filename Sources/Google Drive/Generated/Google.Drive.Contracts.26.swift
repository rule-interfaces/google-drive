import Coder_Macros
public import Form
public import Form_Macros
public import Google_Drive_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
import JSON

extension GoogleDriveContracts.API.Resumable.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Update: Update.Interface, Sendable {
        public protocol Interface {
            func send(
                url: IETF.RFC.`3986`.URI,
                _ headers: GoogleDriveContracts.API.Resumable.Files.Update.Request.SendHeaders,
                _ request: HTTP.Body.Media
            ) async throws(Google.Drive.Failure)
                -> HTTP.Reply.Message<GoogleDriveContracts.API.Resumable.Files.Update.Reply.SendHeaders, GoogleDriveContracts.API.Resumable.Files.Update.Reply.SendReply>
        }
    }
}

extension GoogleDriveContracts.API.Resumable.Files.Update: HTTP.Interface {}

extension GoogleDriveContracts.API.Resumable.Files.Update.Send: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Target.Address()
        HTTP.Header.record(GoogleDriveContracts.API.Resumable.Files.Update.Request.SendHeaders.self)
        HTTP.Body.Media.Coder()
    }

    public static var isAddressed: Bool { true }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GoogleDriveContracts.API.Resumable.Files.Update.Reply.SendHeaders>,
                HTTP.Reply.Cases<GoogleDriveContracts.API.Resumable.Files.Update.Reply.SendReply>
            >,
            Google.Drive.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GoogleDriveContracts.API.Resumable.Files.Update.Reply.SendHeaders.self),
                GoogleDriveContracts.API.Resumable.Files.Update.Reply.SendReply.coder,
                redirects: true
            ),
            or: Google.Drive.Failure.refusal
        )
    }
}

extension GoogleDriveContracts.API.Resumable.Files.Update {
    public enum Request {}
}

extension GoogleDriveContracts.API.Resumable.Files.Update.Request {
    public struct SendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentRange: String?

        public init(contentRange: String? = nil) {
            self.contentRange = contentRange
        }
    }
}

extension GoogleDriveContracts.API.Resumable.Files.Update {
    public enum Reply {}
}

extension GoogleDriveContracts.API.Resumable.Files.Update.Reply {
    public struct SendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleDriveContracts.API.Resumable.Files.Update.Reply {
    public enum SendReply: Hashable, Sendable {
        case ok(Google.Drive.File)
        case created(Google.Drive.File)
        case status308
    }
}

extension GoogleDriveContracts.API.Resumable.Files.Update.Request.SendHeaders {
    public static var names: [String] { ["Content-Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentRange: values.contentRange)
    }

    public var values: Values { .init(contentRange: contentRange) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleDriveContracts.API.Resumable.Files.Update.Request.SendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Range")
        public var contentRange: String?

        public init(contentRange: String? = nil) {
            self.contentRange = contentRange
        }
    }
}

extension GoogleDriveContracts.API.Resumable.Files.Update.Reply.SendHeaders {
    public static var names: [String] { ["Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(range: values.range)
    }

    public var values: Values { .init(range: range) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleDriveContracts.API.Resumable.Files.Update.Reply.SendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Range")
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleDriveContracts.API.Resumable.Files.Update.Reply.SendReply {
    static var coder: HTTP.Reply.Cases<GoogleDriveContracts.API.Resumable.Files.Update.Reply.SendReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Google.Drive.File.coder).parse(&reply))
                case 201: .created(try HTTP.Reply.JSON(Google.Drive.File.coder).parse(&reply))
                case 308: .status308
                default: throw .malformed
                }
            },
            writing: { (value: GoogleDriveContracts.API.Resumable.Files.Update.Reply.SendReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Google.Drive.File.coder).serialize(value, into: &reply)
                case (.created(let value), 201): try HTTP.Reply.JSON(Google.Drive.File.coder).serialize(value, into: &reply)
                case (.status308, 308): break
                default: throw .unprintable
                }
            }
        )
    }
}
