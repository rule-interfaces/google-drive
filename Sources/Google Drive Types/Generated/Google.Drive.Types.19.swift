public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permission: Hashable, Sendable, JSON.Coded {
        @Named("allowFileDiscovery")
        public var allowFileDiscovery: Bool?
        public var deleted: Bool?
        @Named("displayName")
        public var displayName: String?
        public var domain: String?
        @Named("emailAddress")
        public var emailAddress: String?
        @Named("expirationTime")
        public var expirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("inheritedPermissionsDisabled")
        public var inheritedPermissionsDisabled: Bool?
        public var kind: String?
        @Named("pendingOwner")
        public var pendingOwner: Bool?
        @Named("permissionDetails")
        public var permissionDetails: [Google.Drive.Permission.PermissionDetails]?
        @Named("photoLink")
        public var photoLink: String?
        public var role: String?
        @Named("teamDrivePermissionDetails")
        public var teamDrivePermissionDetails: [Google.Drive.Permission.TeamDrivePermissionDetails]?
        public var type: String?
        public var view: String?

        public init(
            allowFileDiscovery: Bool? = nil,
            deleted: Bool? = nil,
            displayName: String? = nil,
            domain: String? = nil,
            emailAddress: String? = nil,
            expirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            inheritedPermissionsDisabled: Bool? = nil,
            kind: String? = nil,
            pendingOwner: Bool? = nil,
            permissionDetails: [Google.Drive.Permission.PermissionDetails]? = nil,
            photoLink: String? = nil,
            role: String? = nil,
            teamDrivePermissionDetails: [Google.Drive.Permission.TeamDrivePermissionDetails]? = nil,
            type: String? = nil,
            view: String? = nil
        ) {
            self.allowFileDiscovery = allowFileDiscovery
            self.deleted = deleted
            self.displayName = displayName
            self.domain = domain
            self.emailAddress = emailAddress
            self.expirationTime = expirationTime
            self.id = id
            self.inheritedPermissionsDisabled = inheritedPermissionsDisabled
            self.kind = kind
            self.pendingOwner = pendingOwner
            self.permissionDetails = permissionDetails
            self.photoLink = photoLink
            self.role = role
            self.teamDrivePermissionDetails = teamDrivePermissionDetails
            self.type = type
            self.view = view
        }
    }
}

extension Google.Drive.Permission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionDetails: Hashable, Sendable, JSON.Coded {
        public var inherited: Bool?
        @Named("inheritedFrom")
        public var inheritedFrom: String?
        @Named("permissionType")
        public var permissionType: String?
        public var role: String?

        public init(inherited: Bool? = nil, inheritedFrom: String? = nil, permissionType: String? = nil, role: String? = nil) {
            self.inherited = inherited
            self.inheritedFrom = inheritedFrom
            self.permissionType = permissionType
            self.role = role
        }
    }
}

extension Google.Drive.Permission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamDrivePermissionDetails: Hashable, Sendable, JSON.Coded {
        public var inherited: Bool?
        @Named("inheritedFrom")
        public var inheritedFrom: String?
        public var role: String?
        @Named("teamDrivePermissionType")
        public var teamDrivePermissionType: String?

        public init(inherited: Bool? = nil, inheritedFrom: String? = nil, role: String? = nil, teamDrivePermissionType: String? = nil) {
            self.inherited = inherited
            self.inheritedFrom = inheritedFrom
            self.role = role
            self.teamDrivePermissionType = teamDrivePermissionType
        }
    }
}
