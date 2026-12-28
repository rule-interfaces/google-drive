public import Google_Drive_Types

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
        _ query: GoogleDriveContracts.API.Files.Permissions.Request.UpdateQuery,
        _ request: GoogleDriveContracts.API.Files.Permissions.Request.Update
    ) async throws(Google.Drive.Failure) -> Google.Drive.Permission {
        try await self.contract.files.permissions.update(fileId: self.fileId, permissionId: self.permissionId, query, request)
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
