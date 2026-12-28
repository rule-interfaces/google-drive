import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        @Named("emailAddress")
        public var emailAddress: String?
        public var kind: String?
        public var me: Bool?
        @Named("permissionId")
        public var permissionId: String?
        @Named("photoLink")
        public var photoLink: String?

        public init(displayName: String? = nil, emailAddress: String? = nil, kind: String? = nil, me: Bool? = nil, permissionId: String? = nil, photoLink: String? = nil) {
            self.displayName = displayName
            self.emailAddress = emailAddress
            self.kind = kind
            self.me = me
            self.permissionId = permissionId
            self.photoLink = photoLink
        }
    }
}
