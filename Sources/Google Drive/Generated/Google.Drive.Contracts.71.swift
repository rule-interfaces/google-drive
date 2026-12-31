public import Coder
public import Google_Drive_Types
public import IETF_RFC_3339

extension Google.Drive.Path.File {
    public struct Permission: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
        package let permissionId: String
    }
}

extension Google.Drive.Path.File {
    public func permission(_ permissionId: String) -> Google.Drive.Path.File.Permission { .init(contract: contract, fileId: fileId, permissionId: permissionId) }
}

extension Google.Drive.Path.File.Permission {
    public func get(
        supportsAllDrives: Bool? = nil,
        supportsTeamDrives: Bool? = nil,
        useDomainAdminAccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.Permission {
        try await self.contract.files.permissions.get(
            fileId: self.fileId,
            permissionId: self.permissionId,
            GoogleDriveContracts.API.Files.Permissions.Request.GetQuery(
                supportsAllDrives: supportsAllDrives,
                supportsTeamDrives: supportsTeamDrives,
                useDomainAdminAccess: useDomainAdminAccess,
                fields: fields
            )
        )
    }

    public func update(
        enforceExpansiveAccess: Bool? = nil,
        removeExpiration: Bool? = nil,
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
        permissionDetails: [GoogleDriveContracts.API.Files.Permissions.Request.Update.PermissionDetails]? = nil,
        photoLink: String? = nil,
        role: String? = nil,
        teamDrivePermissionDetails: [GoogleDriveContracts.API.Files.Permissions.Request.Update.TeamDrivePermissionDetails]? = nil,
        type: String? = nil,
        view: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.Permission {
        try await self.contract.files.permissions.update(
            fileId: self.fileId,
            permissionId: self.permissionId,
            GoogleDriveContracts.API.Files.Permissions.Request.UpdateQuery(
                enforceExpansiveAccess: enforceExpansiveAccess,
                removeExpiration: removeExpiration,
                supportsAllDrives: supportsAllDrives,
                supportsTeamDrives: supportsTeamDrives,
                transferOwnership: transferOwnership,
                useDomainAdminAccess: useDomainAdminAccess,
                fields: fields
            ),
            GoogleDriveContracts.API.Files.Permissions.Request.Update(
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

    public func delete(enforceExpansiveAccess: Bool? = nil, supportsAllDrives: Bool? = nil, supportsTeamDrives: Bool? = nil, useDomainAdminAccess: Bool? = nil) async throws(Google.Drive.Failure) {
        try await self.contract.files.permissions.delete(
            fileId: self.fileId,
            permissionId: self.permissionId,
            GoogleDriveContracts.API.Files.Permissions.Request.DeleteQuery(
                enforceExpansiveAccess: enforceExpansiveAccess,
                supportsAllDrives: supportsAllDrives,
                supportsTeamDrives: supportsTeamDrives,
                useDomainAdminAccess: useDomainAdminAccess
            )
        )
    }
}
