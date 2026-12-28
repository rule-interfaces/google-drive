public import Google_Drive_Types

extension Google.Drive.Path.File {
    public struct Comments: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
    }
}

extension Google.Drive.Path.File {
    public var comments: Google.Drive.Path.File.Comments { .init(contract: contract, fileId: fileId) }
}

extension Google.Drive.Path.File.Comments {
    public func list(
        includeDeleted: Bool? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        startModifiedTime: String? = nil,
        fields: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.CommentList {
        try await self.contract.files.comments.list(
            fileId: self.fileId,
            GoogleDriveContracts.API.Files.Comments.Request.ListQuery(includeDeleted: includeDeleted, pageSize: pageSize, pageToken: pageToken, startModifiedTime: startModifiedTime, fields: fields)
        )
    }

    public func create(
        _ query: GoogleDriveContracts.API.Files.Comments.Request.CreateQuery,
        _ request: GoogleDriveContracts.API.Files.Comments.Request.Create
    ) async throws(Google.Drive.Failure) -> Google.Drive.Comment {
        try await self.contract.files.comments.create(fileId: self.fileId, query, request)
    }
}
