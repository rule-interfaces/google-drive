public import Google_Drive_Types

extension Google.Drive.Path.Changes {
    public struct StartPageToken: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path.Changes {
    public var startPageToken: Google.Drive.Path.Changes.StartPageToken { .init(contract: contract) }
}

extension Google.Drive.Path.Changes.StartPageToken {
    public func get(
        driveId: String? = nil,
        supportsAllDrives: Bool? = nil,
        supportsTeamDrives: Bool? = nil,
        teamDriveId: String? = nil,
        fields: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.StartPageToken {
        try await self.contract.changes.startPageToken.get(
            GoogleDriveContracts.API.Changes.StartPageToken.Request.GetQuery(
                driveId: driveId,
                supportsAllDrives: supportsAllDrives,
                supportsTeamDrives: supportsTeamDrives,
                teamDriveId: teamDriveId,
                fields: fields
            )
        )
    }
}
