public import Google_Drive_Types

extension Google.Drive.Path.File {
    public struct Revisions: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
    }
}

extension Google.Drive.Path.File {
    public var revisions: Google.Drive.Path.File.Revisions { .init(contract: contract, fileId: fileId) }
}

extension Google.Drive.Path.File.Revisions {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.RevisionList {
        try await self.contract.files.revisions.list(fileId: self.fileId, GoogleDriveContracts.API.Files.Revisions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields))
    }
}
