public import Coder
public import Google_Drive_Types
public import IETF_RFC_3339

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
        useDomainAdminAccess: Bool? = nil,
        fields: String? = nil,
        backgroundImageFile: GoogleDriveContracts.API.Drives.Request.Update.BackgroundImageFile? = nil,
        backgroundImageLink: String? = nil,
        capabilities: GoogleDriveContracts.API.Drives.Request.Update.Capabilities? = nil,
        colorRgb: String? = nil,
        createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        hidden: Bool? = nil,
        id: String? = nil,
        kind: String? = nil,
        name: String? = nil,
        orgUnitId: String? = nil,
        restrictions: GoogleDriveContracts.API.Drives.Request.Update.Restrictions? = nil,
        themeId: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.Drive {
        try await self.contract.drives.update(
            driveId: self.driveId,
            GoogleDriveContracts.API.Drives.Request.UpdateQuery(useDomainAdminAccess: useDomainAdminAccess, fields: fields),
            GoogleDriveContracts.API.Drives.Request.Update(
                backgroundImageFile: backgroundImageFile,
                backgroundImageLink: backgroundImageLink,
                capabilities: capabilities,
                colorRgb: colorRgb,
                createdTime: createdTime,
                hidden: hidden,
                id: id,
                kind: kind,
                name: name,
                orgUnitId: orgUnitId,
                restrictions: restrictions,
                themeId: themeId
            )
        )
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
