import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionList: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var permissions: [Google.Drive.Permission]?

        public init(kind: String? = nil, nextPageToken: String? = nil, permissions: [Google.Drive.Permission]? = nil) {
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.permissions = permissions
        }
    }
}
