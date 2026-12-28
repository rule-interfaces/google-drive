public import Google_Drive_Types

extension Google.Drive.Path.File {
    public struct Revision: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
        package let revisionId: String
    }
}

extension Google.Drive.Path.File {
    public func revision(_ revisionId: String) -> Google.Drive.Path.File.Revision { .init(contract: contract, fileId: fileId, revisionId: revisionId) }
}

extension Google.Drive.Path.File.Revision {
    public func get(acknowledgeAbuse: Bool? = nil, fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.Revision {
        try await self.contract.files.revisions.get(
            fileId: self.fileId,
            revisionId: self.revisionId,
            GoogleDriveContracts.API.Files.Revisions.Request.GetQuery(acknowledgeAbuse: acknowledgeAbuse, fields: fields)
        )
    }

    public func update(
        _ query: GoogleDriveContracts.API.Files.Revisions.Request.UpdateQuery,
        _ request: GoogleDriveContracts.API.Files.Revisions.Request.Update
    ) async throws(Google.Drive.Failure) -> Google.Drive.Revision {
        try await self.contract.files.revisions.update(fileId: self.fileId, revisionId: self.revisionId, query, request)
    }

    public func delete() async throws(Google.Drive.Failure) { try await self.contract.files.revisions.delete(fileId: self.fileId, revisionId: self.revisionId) }
}
