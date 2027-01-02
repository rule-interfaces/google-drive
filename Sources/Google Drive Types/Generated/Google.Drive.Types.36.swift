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
    public struct Drive: Hashable, Sendable, JSON.Coded {
        @Named("backgroundImageFile")
        public var backgroundImageFile: Google.Drive.Drive.BackgroundImageFile?
        @Named("backgroundImageLink")
        public var backgroundImageLink: String?
        public var capabilities: Google.Drive.Drive.Capabilities?
        @Named("colorRgb")
        public var colorRgb: String?
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hidden: Bool?
        public var id: String?
        public var kind: String?
        public var name: String?
        @Named("orgUnitId")
        public var orgUnitId: String?
        public var restrictions: Google.Drive.Drive.Restrictions?
        @Named("themeId")
        public var themeId: String?

        public init(
            backgroundImageFile: Google.Drive.Drive.BackgroundImageFile? = nil,
            backgroundImageLink: String? = nil,
            capabilities: Google.Drive.Drive.Capabilities? = nil,
            colorRgb: String? = nil,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hidden: Bool? = nil,
            id: String? = nil,
            kind: String? = nil,
            name: String? = nil,
            orgUnitId: String? = nil,
            restrictions: Google.Drive.Drive.Restrictions? = nil,
            themeId: String? = nil
        ) {
            self.backgroundImageFile = backgroundImageFile
            self.backgroundImageLink = backgroundImageLink
            self.capabilities = capabilities
            self.colorRgb = colorRgb
            self.createdTime = createdTime
            self.hidden = hidden
            self.id = id
            self.kind = kind
            self.name = name
            self.orgUnitId = orgUnitId
            self.restrictions = restrictions
            self.themeId = themeId
        }
    }
}

extension Google.Drive.Drive {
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

extension Google.Drive.Drive {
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
        @Named("canChangeDriveBackground")
        public var canChangeDriveBackground: Bool?
        @Named("canChangeDriveMembersOnlyRestriction")
        public var canChangeDriveMembersOnlyRestriction: Bool?
        @Named("canChangeSharingFoldersRequiresOrganizerPermissionRestriction")
        public var canChangeSharingFoldersRequiresOrganizerPermissionRestriction: Bool?
        @Named("canComment")
        public var canComment: Bool?
        @Named("canCopy")
        public var canCopy: Bool?
        @Named("canDeleteChildren")
        public var canDeleteChildren: Bool?
        @Named("canDeleteDrive")
        public var canDeleteDrive: Bool?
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
        @Named("canRename")
        public var canRename: Bool?
        @Named("canRenameDrive")
        public var canRenameDrive: Bool?
        @Named("canResetDriveRestrictions")
        public var canResetDriveRestrictions: Bool?
        @Named("canShare")
        public var canShare: Bool?
        @Named("canTrashChildren")
        public var canTrashChildren: Bool?

        public init(
            canAddChildren: Bool? = nil,
            canChangeCopyRequiresWriterPermissionRestriction: Bool? = nil,
            canChangeDomainUsersOnlyRestriction: Bool? = nil,
            canChangeDownloadRestriction: Bool? = nil,
            canChangeDriveBackground: Bool? = nil,
            canChangeDriveMembersOnlyRestriction: Bool? = nil,
            canChangeSharingFoldersRequiresOrganizerPermissionRestriction: Bool? = nil,
            canComment: Bool? = nil,
            canCopy: Bool? = nil,
            canDeleteChildren: Bool? = nil,
            canDeleteDrive: Bool? = nil,
            canDownload: Bool? = nil,
            canEdit: Bool? = nil,
            canListChildren: Bool? = nil,
            canManageMembers: Bool? = nil,
            canReadRevisions: Bool? = nil,
            canRename: Bool? = nil,
            canRenameDrive: Bool? = nil,
            canResetDriveRestrictions: Bool? = nil,
            canShare: Bool? = nil,
            canTrashChildren: Bool? = nil
        ) {
            self.canAddChildren = canAddChildren
            self.canChangeCopyRequiresWriterPermissionRestriction = canChangeCopyRequiresWriterPermissionRestriction
            self.canChangeDomainUsersOnlyRestriction = canChangeDomainUsersOnlyRestriction
            self.canChangeDownloadRestriction = canChangeDownloadRestriction
            self.canChangeDriveBackground = canChangeDriveBackground
            self.canChangeDriveMembersOnlyRestriction = canChangeDriveMembersOnlyRestriction
            self.canChangeSharingFoldersRequiresOrganizerPermissionRestriction = canChangeSharingFoldersRequiresOrganizerPermissionRestriction
            self.canComment = canComment
            self.canCopy = canCopy
            self.canDeleteChildren = canDeleteChildren
            self.canDeleteDrive = canDeleteDrive
            self.canDownload = canDownload
            self.canEdit = canEdit
            self.canListChildren = canListChildren
            self.canManageMembers = canManageMembers
            self.canReadRevisions = canReadRevisions
            self.canRename = canRename
            self.canRenameDrive = canRenameDrive
            self.canResetDriveRestrictions = canResetDriveRestrictions
            self.canShare = canShare
            self.canTrashChildren = canTrashChildren
        }
    }
}

extension Google.Drive.Drive {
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
        @Named("driveMembersOnly")
        public var driveMembersOnly: Bool?
        @Named("sharingFoldersRequiresOrganizerPermission")
        public var sharingFoldersRequiresOrganizerPermission: Bool?

        public init(
            adminManagedRestrictions: Bool? = nil,
            copyRequiresWriterPermission: Bool? = nil,
            domainUsersOnly: Bool? = nil,
            downloadRestriction: Google.Drive.DownloadRestriction? = nil,
            driveMembersOnly: Bool? = nil,
            sharingFoldersRequiresOrganizerPermission: Bool? = nil
        ) {
            self.adminManagedRestrictions = adminManagedRestrictions
            self.copyRequiresWriterPermission = copyRequiresWriterPermission
            self.domainUsersOnly = domainUsersOnly
            self.downloadRestriction = downloadRestriction
            self.driveMembersOnly = driveMembersOnly
            self.sharingFoldersRequiresOrganizerPermission = sharingFoldersRequiresOrganizerPermission
        }
    }
}
