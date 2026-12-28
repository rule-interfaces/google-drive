public import Google_Drive_Types

extension Google.Drive.Path {
    public struct Changes: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path {
    public var changes: Google.Drive.Path.Changes { .init(contract: contract) }
}

extension Google.Drive.Path.Changes {
    public func list(
        pageToken: String,
        driveId: String? = nil,
        includeCorpusRemovals: Bool? = nil,
        includeItemsFromAllDrives: Bool? = nil,
        includeLabels: String? = nil,
        includePermissionsForView: String? = nil,
        includeRemoved: Bool? = nil,
        includeTeamDriveItems: Bool? = nil,
        pageSize: Int32? = nil,
        restrictToMyDrive: Bool? = nil,
        spaces: String? = nil,
        supportsAllDrives: Bool? = nil,
        supportsTeamDrives: Bool? = nil,
        teamDriveId: String? = nil,
        fields: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.ChangeList {
        try await self.contract.changes.list(
            GoogleDriveContracts.API.Changes.Request.ListQuery(
                pageToken: pageToken,
                driveId: driveId,
                includeCorpusRemovals: includeCorpusRemovals,
                includeItemsFromAllDrives: includeItemsFromAllDrives,
                includeLabels: includeLabels,
                includePermissionsForView: includePermissionsForView,
                includeRemoved: includeRemoved,
                includeTeamDriveItems: includeTeamDriveItems,
                pageSize: pageSize,
                restrictToMyDrive: restrictToMyDrive,
                spaces: spaces,
                supportsAllDrives: supportsAllDrives,
                supportsTeamDrives: supportsTeamDrives,
                teamDriveId: teamDriveId,
                fields: fields
            )
        )
    }
}
