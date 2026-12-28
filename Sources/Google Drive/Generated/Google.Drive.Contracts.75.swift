public import Google_Drive_Types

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
        _ query: GoogleDriveContracts.API.Teamdrives.Request.UpdateQuery,
        _ request: GoogleDriveContracts.API.Teamdrives.Request.Update
    ) async throws(Google.Drive.Failure) -> Google.Drive.TeamDrive {
        try await self.contract.teamdrives.update(teamDriveId: self.teamDriveId, query, request)
    }

    public func delete() async throws(Google.Drive.Failure) { try await self.contract.teamdrives.delete(teamDriveId: self.teamDriveId) }
}
