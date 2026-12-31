public import Coder
public import Google_Drive_Types
public import IETF_RFC_3339

extension Google.Drive.Path {
    public struct TeamDrive: Sendable {
        package let contract: GoogleDriveContracts.API
        package let teamDriveId: String
    }
}

extension Google.Drive.Path {
    public func teamDrive(_ teamDriveId: String) -> Google.Drive.Path.TeamDrive { .init(contract: contract, teamDriveId: teamDriveId) }
}

extension Google.Drive.Path.TeamDrive {
    public func get(useDomainAdminAccess: Bool? = nil, fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.TeamDrive {
        try await self.contract.teamdrives.get(teamDriveId: self.teamDriveId, GoogleDriveContracts.API.Teamdrives.Request.GetQuery(useDomainAdminAccess: useDomainAdminAccess, fields: fields))
    }

    public func update(
        useDomainAdminAccess: Bool? = nil,
        fields: String? = nil,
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
    ) async throws(Google.Drive.Failure) -> Google.Drive.TeamDrive {
        try await self.contract.teamdrives.update(
            teamDriveId: self.teamDriveId,
            GoogleDriveContracts.API.Teamdrives.Request.UpdateQuery(useDomainAdminAccess: useDomainAdminAccess, fields: fields),
            GoogleDriveContracts.API.Teamdrives.Request.Update(
                backgroundImageFile: backgroundImageFile,
                backgroundImageLink: backgroundImageLink,
                capabilities: capabilities,
                colorRgb: colorRgb,
                createdTime: createdTime,
                id: id,
                kind: kind,
                name: name,
                orgUnitId: orgUnitId,
                restrictions: restrictions,
                themeId: themeId
            )
        )
    }

    public func delete() async throws(Google.Drive.Failure) { try await self.contract.teamdrives.delete(teamDriveId: self.teamDriveId) }
}
