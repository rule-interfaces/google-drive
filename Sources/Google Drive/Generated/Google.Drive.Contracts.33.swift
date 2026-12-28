public import Google_Drive_Types

extension Google.Drive.Path {
    public struct Files: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path {
    public var files: Google.Drive.Path.Files { .init(contract: contract) }
}

extension Google.Drive.Path.Files {
    public func list(
        corpora: String? = nil,
        corpus: GoogleDriveContracts.API.Files.Request.ListQuery.Corpus? = nil,
        driveId: String? = nil,
        includeItemsFromAllDrives: Bool? = nil,
        includeLabels: String? = nil,
        includePermissionsForView: String? = nil,
        includeTeamDriveItems: Bool? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        q: String? = nil,
        spaces: String? = nil,
        supportsAllDrives: Bool? = nil,
        supportsTeamDrives: Bool? = nil,
        teamDriveId: String? = nil,
        fields: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.FileList {
        try await self.contract.files.list(
            GoogleDriveContracts.API.Files.Request.ListQuery(
                corpora: corpora,
                corpus: corpus,
                driveId: driveId,
                includeItemsFromAllDrives: includeItemsFromAllDrives,
                includeLabels: includeLabels,
                includePermissionsForView: includePermissionsForView,
                includeTeamDriveItems: includeTeamDriveItems,
                orderBy: orderBy,
                pageSize: pageSize,
                pageToken: pageToken,
                q: q,
                spaces: spaces,
                supportsAllDrives: supportsAllDrives,
                supportsTeamDrives: supportsTeamDrives,
                teamDriveId: teamDriveId,
                fields: fields
            )
        )
    }

    public func create(_ query: GoogleDriveContracts.API.Files.Request.CreateQuery, _ request: GoogleDriveContracts.API.Files.Request.Create) async throws(Google.Drive.Failure) -> Google.Drive.File {
        try await self.contract.files.create(query, request)
    }
}
