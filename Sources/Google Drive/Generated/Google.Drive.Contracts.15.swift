public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Drive_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleDriveContracts.API.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func list(fileId: String, _ query: GoogleDriveContracts.API.Files.Permissions.Request.ListQuery) async throws(Google.Drive.Failure) -> Google.Drive.PermissionList
            func create(
                fileId: String,
                _ query: GoogleDriveContracts.API.Files.Permissions.Request.CreateQuery,
                _ request: GoogleDriveContracts.API.Files.Permissions.Request.Create
            ) async throws(Google.Drive.Failure) -> Google.Drive.Permission
            func get(fileId: String, permissionId: String, _ query: GoogleDriveContracts.API.Files.Permissions.Request.GetQuery) async throws(Google.Drive.Failure) -> Google.Drive.Permission
            func update(
                fileId: String,
                permissionId: String,
                _ query: GoogleDriveContracts.API.Files.Permissions.Request.UpdateQuery,
                _ request: GoogleDriveContracts.API.Files.Permissions.Request.Update
            ) async throws(Google.Drive.Failure) -> Google.Drive.Permission
            func delete(fileId: String, permissionId: String, _ query: GoogleDriveContracts.API.Files.Permissions.Request.DeleteQuery) async throws(Google.Drive.Failure)
        }
    }
}

extension GoogleDriveContracts.API.Files.Permissions: HTTP.Interface {}

extension GoogleDriveContracts.API.Files.Permissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files"
        \.fileId
        "permissions"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Permissions.Request.ListQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Permissions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/files"
        \.fileId
        "permissions"
        HTTP.Query.form(GoogleDriveContracts.API.Files.Permissions.Request.CreateQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Permissions.Request.Create.self)
    }
}

extension GoogleDriveContracts.API.Files.Permissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/files"
        \.fileId
        "permissions"
        \.permissionId
        HTTP.Query.form(GoogleDriveContracts.API.Files.Permissions.Request.GetQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Permissions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "drive/v3/files"
        \.fileId
        "permissions"
        \.permissionId
        HTTP.Query.form(GoogleDriveContracts.API.Files.Permissions.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Files.Permissions.Request.Update.self)
    }
}

extension GoogleDriveContracts.API.Files.Permissions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "drive/v3/files"
        \.fileId
        "permissions"
        \.permissionId
        HTTP.Query.form(GoogleDriveContracts.API.Files.Permissions.Request.DeleteQuery.self)
    }
}

extension GoogleDriveContracts.API.Files.Permissions {
    public enum Request {}
}

extension GoogleDriveContracts.API.Files.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("includePermissionsForView")
        public var includePermissionsForView: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("supportsAllDrives")
        public var supportsAllDrives: Bool?
        @Named("supportsTeamDrives")
        public var supportsTeamDrives: Bool?
        @Named("useDomainAdminAccess")
        public var useDomainAdminAccess: Bool?
        public var fields: String?

        public init(
            includePermissionsForView: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            supportsAllDrives: Bool? = nil,
            supportsTeamDrives: Bool? = nil,
            useDomainAdminAccess: Bool? = nil,
            fields: String? = nil
        ) {
            self.includePermissionsForView = includePermissionsForView
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.supportsAllDrives = supportsAllDrives
            self.supportsTeamDrives = supportsTeamDrives
            self.useDomainAdminAccess = useDomainAdminAccess
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("emailMessage")
        public var emailMessage: String?
        @Named("enforceExpansiveAccess")
        public var enforceExpansiveAccess: Bool?
        @Named("enforceSingleParent")
        public var enforceSingleParent: Bool?
        @Named("moveToNewOwnersRoot")
        public var moveToNewOwnersRoot: Bool?
        @Named("sendNotificationEmail")
        public var sendNotificationEmail: Bool?
        @Named("supportsAllDrives")
        public var supportsAllDrives: Bool?
        @Named("supportsTeamDrives")
        public var supportsTeamDrives: Bool?
        @Named("transferOwnership")
        public var transferOwnership: Bool?
        @Named("useDomainAdminAccess")
        public var useDomainAdminAccess: Bool?
        public var fields: String?

        public init(
            emailMessage: String? = nil,
            enforceExpansiveAccess: Bool? = nil,
            enforceSingleParent: Bool? = nil,
            moveToNewOwnersRoot: Bool? = nil,
            sendNotificationEmail: Bool? = nil,
            supportsAllDrives: Bool? = nil,
            supportsTeamDrives: Bool? = nil,
            transferOwnership: Bool? = nil,
            useDomainAdminAccess: Bool? = nil,
            fields: String? = nil
        ) {
            self.emailMessage = emailMessage
            self.enforceExpansiveAccess = enforceExpansiveAccess
            self.enforceSingleParent = enforceSingleParent
            self.moveToNewOwnersRoot = moveToNewOwnersRoot
            self.sendNotificationEmail = sendNotificationEmail
            self.supportsAllDrives = supportsAllDrives
            self.supportsTeamDrives = supportsTeamDrives
            self.transferOwnership = transferOwnership
            self.useDomainAdminAccess = useDomainAdminAccess
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        public var permissionDetails: [GoogleDriveContracts.API.Files.Permissions.Request.Create.PermissionDetails]?
        @Named("photoLink")
        public var photoLink: String?
        public var role: String?
        @Named("teamDrivePermissionDetails")
        public var teamDrivePermissionDetails: [GoogleDriveContracts.API.Files.Permissions.Request.Create.TeamDrivePermissionDetails]?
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
            permissionDetails: [GoogleDriveContracts.API.Files.Permissions.Request.Create.PermissionDetails]? = nil,
            photoLink: String? = nil,
            role: String? = nil,
            teamDrivePermissionDetails: [GoogleDriveContracts.API.Files.Permissions.Request.Create.TeamDrivePermissionDetails]? = nil,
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

extension GoogleDriveContracts.API.Files.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("supportsAllDrives")
        public var supportsAllDrives: Bool?
        @Named("supportsTeamDrives")
        public var supportsTeamDrives: Bool?
        @Named("useDomainAdminAccess")
        public var useDomainAdminAccess: Bool?
        public var fields: String?

        public init(supportsAllDrives: Bool? = nil, supportsTeamDrives: Bool? = nil, useDomainAdminAccess: Bool? = nil, fields: String? = nil) {
            self.supportsAllDrives = supportsAllDrives
            self.supportsTeamDrives = supportsTeamDrives
            self.useDomainAdminAccess = useDomainAdminAccess
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("enforceExpansiveAccess")
        public var enforceExpansiveAccess: Bool?
        @Named("removeExpiration")
        public var removeExpiration: Bool?
        @Named("supportsAllDrives")
        public var supportsAllDrives: Bool?
        @Named("supportsTeamDrives")
        public var supportsTeamDrives: Bool?
        @Named("transferOwnership")
        public var transferOwnership: Bool?
        @Named("useDomainAdminAccess")
        public var useDomainAdminAccess: Bool?
        public var fields: String?

        public init(
            enforceExpansiveAccess: Bool? = nil,
            removeExpiration: Bool? = nil,
            supportsAllDrives: Bool? = nil,
            supportsTeamDrives: Bool? = nil,
            transferOwnership: Bool? = nil,
            useDomainAdminAccess: Bool? = nil,
            fields: String? = nil
        ) {
            self.enforceExpansiveAccess = enforceExpansiveAccess
            self.removeExpiration = removeExpiration
            self.supportsAllDrives = supportsAllDrives
            self.supportsTeamDrives = supportsTeamDrives
            self.transferOwnership = transferOwnership
            self.useDomainAdminAccess = useDomainAdminAccess
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Files.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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
        public var permissionDetails: [GoogleDriveContracts.API.Files.Permissions.Request.Update.PermissionDetails]?
        @Named("photoLink")
        public var photoLink: String?
        public var role: String?
        @Named("teamDrivePermissionDetails")
        public var teamDrivePermissionDetails: [GoogleDriveContracts.API.Files.Permissions.Request.Update.TeamDrivePermissionDetails]?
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
            permissionDetails: [GoogleDriveContracts.API.Files.Permissions.Request.Update.PermissionDetails]? = nil,
            photoLink: String? = nil,
            role: String? = nil,
            teamDrivePermissionDetails: [GoogleDriveContracts.API.Files.Permissions.Request.Update.TeamDrivePermissionDetails]? = nil,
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

extension GoogleDriveContracts.API.Files.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("enforceExpansiveAccess")
        public var enforceExpansiveAccess: Bool?
        @Named("supportsAllDrives")
        public var supportsAllDrives: Bool?
        @Named("supportsTeamDrives")
        public var supportsTeamDrives: Bool?
        @Named("useDomainAdminAccess")
        public var useDomainAdminAccess: Bool?

        public init(enforceExpansiveAccess: Bool? = nil, supportsAllDrives: Bool? = nil, supportsTeamDrives: Bool? = nil, useDomainAdminAccess: Bool? = nil) {
            self.enforceExpansiveAccess = enforceExpansiveAccess
            self.supportsAllDrives = supportsAllDrives
            self.supportsTeamDrives = supportsTeamDrives
            self.useDomainAdminAccess = useDomainAdminAccess
        }
    }
}

extension GoogleDriveContracts.API.Files.Permissions.Request.Create {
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

extension GoogleDriveContracts.API.Files.Permissions.Request.Create {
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

extension GoogleDriveContracts.API.Files.Permissions.Request.Update {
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

extension GoogleDriveContracts.API.Files.Permissions.Request.Update {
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
