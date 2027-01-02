public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Drive_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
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

extension GoogleDriveContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teamdrives: Teamdrives.Interface, Sendable {
        public protocol Interface {
            func list(_ query: GoogleDriveContracts.API.Teamdrives.Request.ListQuery) async throws(Google.Drive.Failure) -> Google.Drive.TeamDriveList
            func create(
                _ query: GoogleDriveContracts.API.Teamdrives.Request.CreateQuery,
                _ request: GoogleDriveContracts.API.Teamdrives.Request.Create
            ) async throws(Google.Drive.Failure) -> Google.Drive.TeamDrive
            func get(teamDriveId: String, _ query: GoogleDriveContracts.API.Teamdrives.Request.GetQuery) async throws(Google.Drive.Failure) -> Google.Drive.TeamDrive
            func update(
                teamDriveId: String,
                _ query: GoogleDriveContracts.API.Teamdrives.Request.UpdateQuery,
                _ request: GoogleDriveContracts.API.Teamdrives.Request.Update
            ) async throws(Google.Drive.Failure) -> Google.Drive.TeamDrive
            func delete(teamDriveId: String) async throws(Google.Drive.Failure)
        }
    }
}

extension GoogleDriveContracts.API.Teamdrives: HTTP.Interface {}

extension GoogleDriveContracts.API.Teamdrives.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/teamdrives"
        HTTP.Query.form(GoogleDriveContracts.API.Teamdrives.Request.ListQuery.self)
    }
}

extension GoogleDriveContracts.API.Teamdrives.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "drive/v3/teamdrives"
        HTTP.Query.form(GoogleDriveContracts.API.Teamdrives.Request.CreateQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Teamdrives.Request.Create.self)
    }
}

extension GoogleDriveContracts.API.Teamdrives.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "drive/v3/teamdrives"
        \.teamDriveId
        HTTP.Query.form(GoogleDriveContracts.API.Teamdrives.Request.GetQuery.self)
    }
}

extension GoogleDriveContracts.API.Teamdrives.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "drive/v3/teamdrives"
        \.teamDriveId
        HTTP.Query.form(GoogleDriveContracts.API.Teamdrives.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleDriveContracts.API.Teamdrives.Request.Update.self)
    }
}

extension GoogleDriveContracts.API.Teamdrives.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "drive/v3/teamdrives"
        \.teamDriveId
    }
}

extension GoogleDriveContracts.API.Teamdrives {
    public enum Request {}
}

extension GoogleDriveContracts.API.Teamdrives.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var q: String?
        @Named("useDomainAdminAccess")
        public var useDomainAdminAccess: Bool?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, q: String? = nil, useDomainAdminAccess: Bool? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.q = q
            self.useDomainAdminAccess = useDomainAdminAccess
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Teamdrives.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("requestId")
        public var requestId: String
        public var fields: String?

        public init(requestId: String, fields: String? = nil) {
            self.requestId = requestId
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Teamdrives.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("backgroundImageFile")
        public var backgroundImageFile: GoogleDriveContracts.API.Teamdrives.Request.Create.BackgroundImageFile?
        @Named("backgroundImageLink")
        public var backgroundImageLink: String?
        public var capabilities: GoogleDriveContracts.API.Teamdrives.Request.Create.Capabilities?
        @Named("colorRgb")
        public var colorRgb: String?
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var kind: String?
        public var name: String?
        @Named("orgUnitId")
        public var orgUnitId: String?
        public var restrictions: GoogleDriveContracts.API.Teamdrives.Request.Create.Restrictions?
        @Named("themeId")
        public var themeId: String?

        public init(
            backgroundImageFile: GoogleDriveContracts.API.Teamdrives.Request.Create.BackgroundImageFile? = nil,
            backgroundImageLink: String? = nil,
            capabilities: GoogleDriveContracts.API.Teamdrives.Request.Create.Capabilities? = nil,
            colorRgb: String? = nil,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            kind: String? = nil,
            name: String? = nil,
            orgUnitId: String? = nil,
            restrictions: GoogleDriveContracts.API.Teamdrives.Request.Create.Restrictions? = nil,
            themeId: String? = nil
        ) {
            self.backgroundImageFile = backgroundImageFile
            self.backgroundImageLink = backgroundImageLink
            self.capabilities = capabilities
            self.colorRgb = colorRgb
            self.createdTime = createdTime
            self.id = id
            self.kind = kind
            self.name = name
            self.orgUnitId = orgUnitId
            self.restrictions = restrictions
            self.themeId = themeId
        }
    }
}

extension GoogleDriveContracts.API.Teamdrives.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("useDomainAdminAccess")
        public var useDomainAdminAccess: Bool?
        public var fields: String?

        public init(useDomainAdminAccess: Bool? = nil, fields: String? = nil) {
            self.useDomainAdminAccess = useDomainAdminAccess
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Teamdrives.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("useDomainAdminAccess")
        public var useDomainAdminAccess: Bool?
        public var fields: String?

        public init(useDomainAdminAccess: Bool? = nil, fields: String? = nil) {
            self.useDomainAdminAccess = useDomainAdminAccess
            self.fields = fields
        }
    }
}

extension GoogleDriveContracts.API.Teamdrives.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("backgroundImageFile")
        public var backgroundImageFile: GoogleDriveContracts.API.Teamdrives.Request.Update.BackgroundImageFile?
        @Named("backgroundImageLink")
        public var backgroundImageLink: String?
        public var capabilities: GoogleDriveContracts.API.Teamdrives.Request.Update.Capabilities?
        @Named("colorRgb")
        public var colorRgb: String?
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var kind: String?
        public var name: String?
        @Named("orgUnitId")
        public var orgUnitId: String?
        public var restrictions: GoogleDriveContracts.API.Teamdrives.Request.Update.Restrictions?
        @Named("themeId")
        public var themeId: String?

        public init(
            backgroundImageFile: GoogleDriveContracts.API.Teamdrives.Request.Update.BackgroundImageFile? = nil,
            backgroundImageLink: String? = nil,
            capabilities: GoogleDriveContracts.API.Teamdrives.Request.Update.Capabilities? = nil,
            colorRgb: String? = nil,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            kind: String? = nil,
            name: String? = nil,
            orgUnitId: String? = nil,
            restrictions: GoogleDriveContracts.API.Teamdrives.Request.Update.Restrictions? = nil,
            themeId: String? = nil
        ) {
            self.backgroundImageFile = backgroundImageFile
            self.backgroundImageLink = backgroundImageLink
            self.capabilities = capabilities
            self.colorRgb = colorRgb
            self.createdTime = createdTime
            self.id = id
            self.kind = kind
            self.name = name
            self.orgUnitId = orgUnitId
            self.restrictions = restrictions
            self.themeId = themeId
        }
    }
}

extension GoogleDriveContracts.API.Teamdrives.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackgroundImageFile: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var width: Google.ProtocolBuffers.Floating?
        @Named("xCoordinate")
        public var xCoordinate: Google.ProtocolBuffers.Floating?
        @Named("yCoordinate")
        public var yCoordinate: Google.ProtocolBuffers.Floating?

        public init(id: String? = nil, width: Google.ProtocolBuffers.Floating? = nil, xCoordinate: Google.ProtocolBuffers.Floating? = nil, yCoordinate: Google.ProtocolBuffers.Floating? = nil) {
            self.id = id
            self.width = width
            self.xCoordinate = xCoordinate
            self.yCoordinate = yCoordinate
        }
    }
}

extension GoogleDriveContracts.API.Teamdrives.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        @Named("canAddChildren")
        public var canAddChildren: Bool?
        @Named("canChangeCopyRequiresWriterPermissionRestriction")
        public var canChangeCopyRequiresWriterPermissionRestriction: Bool?
        @Named("canChangeDomainUsersOnlyRestriction")
        public var canChangeDomainUsersOnlyRestriction: Bool?
        @Named("canChangeDownloadRestriction")
        public var canChangeDownloadRestriction: Bool?
        @Named("canChangeSharingFoldersRequiresOrganizerPermissionRestriction")
        public var canChangeSharingFoldersRequiresOrganizerPermissionRestriction: Bool?
        @Named("canChangeTeamDriveBackground")
        public var canChangeTeamDriveBackground: Bool?
        @Named("canChangeTeamMembersOnlyRestriction")
        public var canChangeTeamMembersOnlyRestriction: Bool?
        @Named("canComment")
        public var canComment: Bool?
        @Named("canCopy")
        public var canCopy: Bool?
        @Named("canDeleteChildren")
        public var canDeleteChildren: Bool?
        @Named("canDeleteTeamDrive")
        public var canDeleteTeamDrive: Bool?
        @Named("canDownload")
        public var canDownload: Bool?
        @Named("canEdit")
        public var canEdit: Bool?
        @Named("canListChildren")
        public var canListChildren: Bool?
        @Named("canManageMembers")
        public var canManageMembers: Bool?
        @Named("canReadRevisions")
        public var canReadRevisions: Bool?
        @Named("canRemoveChildren")
        public var canRemoveChildren: Bool?
        @Named("canRename")
        public var canRename: Bool?
        @Named("canRenameTeamDrive")
        public var canRenameTeamDrive: Bool?
        @Named("canResetTeamDriveRestrictions")
        public var canResetTeamDriveRestrictions: Bool?
        @Named("canShare")
        public var canShare: Bool?
        @Named("canTrashChildren")
        public var canTrashChildren: Bool?

        public init(
            canAddChildren: Bool? = nil,
            canChangeCopyRequiresWriterPermissionRestriction: Bool? = nil,
            canChangeDomainUsersOnlyRestriction: Bool? = nil,
            canChangeDownloadRestriction: Bool? = nil,
            canChangeSharingFoldersRequiresOrganizerPermissionRestriction: Bool? = nil,
            canChangeTeamDriveBackground: Bool? = nil,
            canChangeTeamMembersOnlyRestriction: Bool? = nil,
            canComment: Bool? = nil,
            canCopy: Bool? = nil,
            canDeleteChildren: Bool? = nil,
            canDeleteTeamDrive: Bool? = nil,
            canDownload: Bool? = nil,
            canEdit: Bool? = nil,
            canListChildren: Bool? = nil,
            canManageMembers: Bool? = nil,
            canReadRevisions: Bool? = nil,
            canRemoveChildren: Bool? = nil,
            canRename: Bool? = nil,
            canRenameTeamDrive: Bool? = nil,
            canResetTeamDriveRestrictions: Bool? = nil,
            canShare: Bool? = nil,
            canTrashChildren: Bool? = nil
        ) {
            self.canAddChildren = canAddChildren
            self.canChangeCopyRequiresWriterPermissionRestriction = canChangeCopyRequiresWriterPermissionRestriction
            self.canChangeDomainUsersOnlyRestriction = canChangeDomainUsersOnlyRestriction
            self.canChangeDownloadRestriction = canChangeDownloadRestriction
            self.canChangeSharingFoldersRequiresOrganizerPermissionRestriction = canChangeSharingFoldersRequiresOrganizerPermissionRestriction
            self.canChangeTeamDriveBackground = canChangeTeamDriveBackground
            self.canChangeTeamMembersOnlyRestriction = canChangeTeamMembersOnlyRestriction
            self.canComment = canComment
            self.canCopy = canCopy
            self.canDeleteChildren = canDeleteChildren
            self.canDeleteTeamDrive = canDeleteTeamDrive
            self.canDownload = canDownload
            self.canEdit = canEdit
            self.canListChildren = canListChildren
            self.canManageMembers = canManageMembers
            self.canReadRevisions = canReadRevisions
            self.canRemoveChildren = canRemoveChildren
            self.canRename = canRename
            self.canRenameTeamDrive = canRenameTeamDrive
            self.canResetTeamDriveRestrictions = canResetTeamDriveRestrictions
            self.canShare = canShare
            self.canTrashChildren = canTrashChildren
        }
    }
}

extension GoogleDriveContracts.API.Teamdrives.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restrictions: Hashable, Sendable, JSON.Coded {
        @Named("adminManagedRestrictions")
        public var adminManagedRestrictions: Bool?
        @Named("copyRequiresWriterPermission")
        public var copyRequiresWriterPermission: Bool?
        @Named("domainUsersOnly")
        public var domainUsersOnly: Bool?
        @Named("downloadRestriction")
        public var downloadRestriction: Google.Drive.DownloadRestriction?
        @Named("sharingFoldersRequiresOrganizerPermission")
        public var sharingFoldersRequiresOrganizerPermission: Bool?
        @Named("teamMembersOnly")
        public var teamMembersOnly: Bool?

        public init(
            adminManagedRestrictions: Bool? = nil,
            copyRequiresWriterPermission: Bool? = nil,
            domainUsersOnly: Bool? = nil,
            downloadRestriction: Google.Drive.DownloadRestriction? = nil,
            sharingFoldersRequiresOrganizerPermission: Bool? = nil,
            teamMembersOnly: Bool? = nil
        ) {
            self.adminManagedRestrictions = adminManagedRestrictions
            self.copyRequiresWriterPermission = copyRequiresWriterPermission
            self.domainUsersOnly = domainUsersOnly
            self.downloadRestriction = downloadRestriction
            self.sharingFoldersRequiresOrganizerPermission = sharingFoldersRequiresOrganizerPermission
            self.teamMembersOnly = teamMembersOnly
        }
    }
}

extension GoogleDriveContracts.API.Teamdrives.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackgroundImageFile: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var width: Google.ProtocolBuffers.Floating?
        @Named("xCoordinate")
        public var xCoordinate: Google.ProtocolBuffers.Floating?
        @Named("yCoordinate")
        public var yCoordinate: Google.ProtocolBuffers.Floating?

        public init(id: String? = nil, width: Google.ProtocolBuffers.Floating? = nil, xCoordinate: Google.ProtocolBuffers.Floating? = nil, yCoordinate: Google.ProtocolBuffers.Floating? = nil) {
            self.id = id
            self.width = width
            self.xCoordinate = xCoordinate
            self.yCoordinate = yCoordinate
        }
    }
}

extension GoogleDriveContracts.API.Teamdrives.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        @Named("canAddChildren")
        public var canAddChildren: Bool?
        @Named("canChangeCopyRequiresWriterPermissionRestriction")
        public var canChangeCopyRequiresWriterPermissionRestriction: Bool?
        @Named("canChangeDomainUsersOnlyRestriction")
        public var canChangeDomainUsersOnlyRestriction: Bool?
        @Named("canChangeDownloadRestriction")
        public var canChangeDownloadRestriction: Bool?
        @Named("canChangeSharingFoldersRequiresOrganizerPermissionRestriction")
        public var canChangeSharingFoldersRequiresOrganizerPermissionRestriction: Bool?
        @Named("canChangeTeamDriveBackground")
        public var canChangeTeamDriveBackground: Bool?
        @Named("canChangeTeamMembersOnlyRestriction")
        public var canChangeTeamMembersOnlyRestriction: Bool?
        @Named("canComment")
        public var canComment: Bool?
        @Named("canCopy")
        public var canCopy: Bool?
        @Named("canDeleteChildren")
        public var canDeleteChildren: Bool?
        @Named("canDeleteTeamDrive")
        public var canDeleteTeamDrive: Bool?
        @Named("canDownload")
        public var canDownload: Bool?
        @Named("canEdit")
        public var canEdit: Bool?
        @Named("canListChildren")
        public var canListChildren: Bool?
        @Named("canManageMembers")
        public var canManageMembers: Bool?
        @Named("canReadRevisions")
        public var canReadRevisions: Bool?
        @Named("canRemoveChildren")
        public var canRemoveChildren: Bool?
        @Named("canRename")
        public var canRename: Bool?
        @Named("canRenameTeamDrive")
        public var canRenameTeamDrive: Bool?
        @Named("canResetTeamDriveRestrictions")
        public var canResetTeamDriveRestrictions: Bool?
        @Named("canShare")
        public var canShare: Bool?
        @Named("canTrashChildren")
        public var canTrashChildren: Bool?

        public init(
            canAddChildren: Bool? = nil,
            canChangeCopyRequiresWriterPermissionRestriction: Bool? = nil,
            canChangeDomainUsersOnlyRestriction: Bool? = nil,
            canChangeDownloadRestriction: Bool? = nil,
            canChangeSharingFoldersRequiresOrganizerPermissionRestriction: Bool? = nil,
            canChangeTeamDriveBackground: Bool? = nil,
            canChangeTeamMembersOnlyRestriction: Bool? = nil,
            canComment: Bool? = nil,
            canCopy: Bool? = nil,
            canDeleteChildren: Bool? = nil,
            canDeleteTeamDrive: Bool? = nil,
            canDownload: Bool? = nil,
            canEdit: Bool? = nil,
            canListChildren: Bool? = nil,
            canManageMembers: Bool? = nil,
            canReadRevisions: Bool? = nil,
            canRemoveChildren: Bool? = nil,
            canRename: Bool? = nil,
            canRenameTeamDrive: Bool? = nil,
            canResetTeamDriveRestrictions: Bool? = nil,
            canShare: Bool? = nil,
            canTrashChildren: Bool? = nil
        ) {
            self.canAddChildren = canAddChildren
            self.canChangeCopyRequiresWriterPermissionRestriction = canChangeCopyRequiresWriterPermissionRestriction
            self.canChangeDomainUsersOnlyRestriction = canChangeDomainUsersOnlyRestriction
            self.canChangeDownloadRestriction = canChangeDownloadRestriction
            self.canChangeSharingFoldersRequiresOrganizerPermissionRestriction = canChangeSharingFoldersRequiresOrganizerPermissionRestriction
            self.canChangeTeamDriveBackground = canChangeTeamDriveBackground
            self.canChangeTeamMembersOnlyRestriction = canChangeTeamMembersOnlyRestriction
            self.canComment = canComment
            self.canCopy = canCopy
            self.canDeleteChildren = canDeleteChildren
            self.canDeleteTeamDrive = canDeleteTeamDrive
            self.canDownload = canDownload
            self.canEdit = canEdit
            self.canListChildren = canListChildren
            self.canManageMembers = canManageMembers
            self.canReadRevisions = canReadRevisions
            self.canRemoveChildren = canRemoveChildren
            self.canRename = canRename
            self.canRenameTeamDrive = canRenameTeamDrive
            self.canResetTeamDriveRestrictions = canResetTeamDriveRestrictions
            self.canShare = canShare
            self.canTrashChildren = canTrashChildren
        }
    }
}

extension GoogleDriveContracts.API.Teamdrives.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Restrictions: Hashable, Sendable, JSON.Coded {
        @Named("adminManagedRestrictions")
        public var adminManagedRestrictions: Bool?
        @Named("copyRequiresWriterPermission")
        public var copyRequiresWriterPermission: Bool?
        @Named("domainUsersOnly")
        public var domainUsersOnly: Bool?
        @Named("downloadRestriction")
        public var downloadRestriction: Google.Drive.DownloadRestriction?
        @Named("sharingFoldersRequiresOrganizerPermission")
        public var sharingFoldersRequiresOrganizerPermission: Bool?
        @Named("teamMembersOnly")
        public var teamMembersOnly: Bool?

        public init(
            adminManagedRestrictions: Bool? = nil,
            copyRequiresWriterPermission: Bool? = nil,
            domainUsersOnly: Bool? = nil,
            downloadRestriction: Google.Drive.DownloadRestriction? = nil,
            sharingFoldersRequiresOrganizerPermission: Bool? = nil,
            teamMembersOnly: Bool? = nil
        ) {
            self.adminManagedRestrictions = adminManagedRestrictions
            self.copyRequiresWriterPermission = copyRequiresWriterPermission
            self.domainUsersOnly = domainUsersOnly
            self.downloadRestriction = downloadRestriction
            self.sharingFoldersRequiresOrganizerPermission = sharingFoldersRequiresOrganizerPermission
            self.teamMembersOnly = teamMembersOnly
        }
    }
}
