public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamDrive: Hashable, Sendable, JSON.Coded {
        @Named("backgroundImageFile")
        public var backgroundImageFile: Google.Drive.TeamDrive.BackgroundImageFile?
        @Named("backgroundImageLink")
        public var backgroundImageLink: String?
        public var capabilities: Google.Drive.TeamDrive.Capabilities?
        @Named("colorRgb")
        public var colorRgb: String?
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var kind: String?
        public var name: String?
        @Named("orgUnitId")
        public var orgUnitId: String?
        public var restrictions: Google.Drive.TeamDrive.Restrictions?
        @Named("themeId")
        public var themeId: String?

        public init(
            backgroundImageFile: Google.Drive.TeamDrive.BackgroundImageFile? = nil,
            backgroundImageLink: String? = nil,
            capabilities: Google.Drive.TeamDrive.Capabilities? = nil,
            colorRgb: String? = nil,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            kind: String? = nil,
            name: String? = nil,
            orgUnitId: String? = nil,
            restrictions: Google.Drive.TeamDrive.Restrictions? = nil,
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

extension Google.Drive.TeamDrive {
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

extension Google.Drive.TeamDrive {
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

extension Google.Drive.TeamDrive {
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
