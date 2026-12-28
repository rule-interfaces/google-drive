public import Google_Drive_Types

extension Google.Drive.Path {
    public struct Drive: Sendable {
        package let contract: GoogleDriveContracts.API
        package let driveId: String
    }
}

extension Google.Drive.Path {
    public func drive(_ driveId: String) -> Google.Drive.Path.Drive { .init(contract: contract, driveId: driveId) }
}

extension Google.Drive.Path.Drive {
    public func get(useDomainAdminAccess: Bool? = nil, fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.Drive {
        try await self.contract.drives.get(driveId: self.driveId, GoogleDriveContracts.API.Drives.Request.GetQuery(useDomainAdminAccess: useDomainAdminAccess, fields: fields))
    }

    public func update(
        _ query: GoogleDriveContracts.API.Drives.Request.UpdateQuery,
        _ request: GoogleDriveContracts.API.Drives.Request.Update
    ) async throws(Google.Drive.Failure) -> Google.Drive.Drive {
        try await self.contract.drives.update(driveId: self.driveId, query, request)
    }

    public func delete(allowItemDeletion: Bool? = nil, useDomainAdminAccess: Bool? = nil) async throws(Google.Drive.Failure) {
        try await self.contract.drives.delete(
            driveId: self.driveId,
            GoogleDriveContracts.API.Drives.Request.DeleteQuery(allowItemDeletion: allowItemDeletion, useDomainAdminAccess: useDomainAdminAccess)
        )
    }

    public func hide(fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.Drive {
        try await self.contract.drives.hide(driveId: self.driveId, GoogleDriveContracts.API.Drives.Request.HideQuery(fields: fields))
    }

    public func unhide(fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.Drive {
        try await self.contract.drives.unhide(driveId: self.driveId, GoogleDriveContracts.API.Drives.Request.UnhideQuery(fields: fields))
    }
}
