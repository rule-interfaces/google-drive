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

extension GoogleDriveContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, _ query: GoogleDriveContracts.API.Apps.Request.GetQuery) async throws(Google.Drive.Failure) -> Google.Drive.App
            func list(_ query: GoogleDriveContracts.API.Apps.Request.ListQuery) async throws(Google.Drive.Failure) -> Google.Drive.AppList
        }
    }
}

extension GoogleDriveContracts.API.Apps: HTTP.Interface {}

extension GoogleDriveContracts.API.Apps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/apps"
        \.appId
        HTTP.Query.form(GoogleDriveContracts.API.Apps.Request.GetQuery.self)
    }
}

extension GoogleDriveContracts.API.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/apps"
        HTTP.Query.form(GoogleDriveContracts.API.Apps.Request.ListQuery.self)
    }
}

extension GoogleDriveContracts.API.Apps {
    public enum Request {}
}

extension GoogleDriveContracts.API.Apps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Apps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("appFilterExtensions")
        public var appFilterExtensions: String?
        @Named("appFilterMimeTypes")
        public var appFilterMimeTypes: String?
        @Named("languageCode")
        public var languageCode: String?
        public var fields: String?

        public init(appFilterExtensions: String? = nil, appFilterMimeTypes: String? = nil, languageCode: String? = nil, fields: String? = nil) {
            self.appFilterExtensions = appFilterExtensions
            self.appFilterMimeTypes = appFilterMimeTypes
            self.languageCode = languageCode
            self.fields = fields
        }
    }
}
