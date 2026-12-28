public import Google_Drive_Types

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
        _ query: GoogleDriveContracts.API.Files.Permissions.Request.CreateQuery,
        _ request: GoogleDriveContracts.API.Files.Permissions.Request.Create
    ) async throws(Google.Drive.Failure) -> Google.Drive.Permission {
        try await self.contract.files.permissions.create(fileId: self.fileId, query, request)
    }
}
