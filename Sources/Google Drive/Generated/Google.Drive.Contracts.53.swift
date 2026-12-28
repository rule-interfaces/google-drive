public import Google_Drive_Types

extension Google.Drive.Path {
    public struct File: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
    }
}

extension Google.Drive.Path {
    public func file(_ fileId: String) -> Google.Drive.Path.File { .init(contract: contract, fileId: fileId) }
}

extension Google.Drive.Path.File {
    public func copy(_ query: GoogleDriveContracts.API.Files.Request.CopyQuery, _ request: GoogleDriveContracts.API.Files.Request.Copy) async throws(Google.Drive.Failure) -> Google.Drive.File {
        try await self.contract.files.copy(fileId: self.fileId, query, request)
    }

    public func get(
        acknowledgeAbuse: Bool? = nil,
        includeLabels: String? = nil,
        includePermissionsForView: String? = nil,
        supportsAllDrives: Bool? = nil,
        supportsTeamDrives: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.File {
        try await self.contract.files.get(
            fileId: self.fileId,
            GoogleDriveContracts.API.Files.Request.GetQuery(
                acknowledgeAbuse: acknowledgeAbuse,
                includeLabels: includeLabels,
                includePermissionsForView: includePermissionsForView,
                supportsAllDrives: supportsAllDrives,
                supportsTeamDrives: supportsTeamDrives,
                fields: fields
            )
        )
    }

    public func update(_ query: GoogleDriveContracts.API.Files.Request.UpdateQuery, _ request: GoogleDriveContracts.API.Files.Request.Update) async throws(Google.Drive.Failure) -> Google.Drive.File {
        try await self.contract.files.update(fileId: self.fileId, query, request)
    }

    public func delete(enforceSingleParent: Bool? = nil, supportsAllDrives: Bool? = nil, supportsTeamDrives: Bool? = nil) async throws(Google.Drive.Failure) {
        try await self.contract.files.delete(
            fileId: self.fileId,
            GoogleDriveContracts.API.Files.Request.DeleteQuery(enforceSingleParent: enforceSingleParent, supportsAllDrives: supportsAllDrives, supportsTeamDrives: supportsTeamDrives)
        )
    }

    public func download(mimeType: String? = nil, revisionId: String? = nil, fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.Operation {
        try await self.contract.files.downloadFileId(fileId: self.fileId, GoogleDriveContracts.API.Files.Request.DownloadFileIdQuery(mimeType: mimeType, revisionId: revisionId, fields: fields))
    }

    public func modifyLabels(
        _ query: GoogleDriveContracts.API.Files.Request.ModifyLabelsQuery,
        _ request: GoogleDriveContracts.API.Files.Request.ModifyLabels
    ) async throws(Google.Drive.Failure) -> Google.Drive.ModifyLabelsResponse {
        try await self.contract.files.modifyLabels(fileId: self.fileId, query, request)
    }

    public func watch(_ query: GoogleDriveContracts.API.Files.Request.WatchQuery, _ request: GoogleDriveContracts.API.Files.Request.Watch) async throws(Google.Drive.Failure) -> Google.Drive.Channel {
        try await self.contract.files.watch(fileId: self.fileId, query, request)
    }
}
