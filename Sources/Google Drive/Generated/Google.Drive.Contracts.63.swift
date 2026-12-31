public import Coder
public import Google_Drive_Types
public import IETF_RFC_3339

extension Google.Drive.Path.File {
    public struct Permissions: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
    }
}

extension Google.Drive.Path.File {
    public var permissions: Google.Drive.Path.File.Permissions { .init(contract: contract, fileId: fileId) }
}

extension Google.Drive.Path.File.Permissions {
    public func list(
        includePermissionsForView: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        supportsAllDrives: Bool? = nil,
        supportsTeamDrives: Bool? = nil,
        useDomainAdminAccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.PermissionList {
        try await self.contract.files.permissions.list(
            fileId: self.fileId,
            GoogleDriveContracts.API.Files.Permissions.Request.ListQuery(
                includePermissionsForView: includePermissionsForView,
                pageSize: pageSize,
                pageToken: pageToken,
                supportsAllDrives: supportsAllDrives,
                supportsTeamDrives: supportsTeamDrives,
                useDomainAdminAccess: useDomainAdminAccess,
                fields: fields
            )
        )
    }

    public func create(
        emailMessage: String? = nil,
        enforceExpansiveAccess: Bool? = nil,
        enforceSingleParent: Bool? = nil,
        moveToNewOwnersRoot: Bool? = nil,
        sendNotificationEmail: Bool? = nil,
        supportsAllDrives: Bool? = nil,
        supportsTeamDrives: Bool? = nil,
        transferOwnership: Bool? = nil,
        useDomainAdminAccess: Bool? = nil,
        fields: String? = nil,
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
    ) async throws(Google.Drive.Failure) -> Google.Drive.Permission {
        try await self.contract.files.permissions.create(
            fileId: self.fileId,
            GoogleDriveContracts.API.Files.Permissions.Request.CreateQuery(
                emailMessage: emailMessage,
                enforceExpansiveAccess: enforceExpansiveAccess,
                enforceSingleParent: enforceSingleParent,
                moveToNewOwnersRoot: moveToNewOwnersRoot,
                sendNotificationEmail: sendNotificationEmail,
                supportsAllDrives: supportsAllDrives,
                supportsTeamDrives: supportsTeamDrives,
                transferOwnership: transferOwnership,
                useDomainAdminAccess: useDomainAdminAccess,
                fields: fields
            ),
            GoogleDriveContracts.API.Files.Permissions.Request.Create(
                allowFileDiscovery: allowFileDiscovery,
                deleted: deleted,
                displayName: displayName,
                domain: domain,
                emailAddress: emailAddress,
                expirationTime: expirationTime,
                id: id,
                inheritedPermissionsDisabled: inheritedPermissionsDisabled,
                kind: kind,
                pendingOwner: pendingOwner,
                permissionDetails: permissionDetails,
                photoLink: photoLink,
                role: role,
                teamDrivePermissionDetails: teamDrivePermissionDetails,
                type: type,
                view: view
            )
        )
    }
}
