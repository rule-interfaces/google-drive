public import Google_Drive_Types

extension Google.Drive.Path.File {
    public struct Comment: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
        package let commentId: String
    }
}

extension Google.Drive.Path.File {
    public func comment(_ commentId: String) -> Google.Drive.Path.File.Comment { .init(contract: contract, fileId: fileId, commentId: commentId) }
}

extension Google.Drive.Path.File.Comment {
    public func get(includeDeleted: Bool? = nil, fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.Comment {
        try await self.contract.files.comments.get(
            fileId: self.fileId,
            commentId: self.commentId,
            GoogleDriveContracts.API.Files.Comments.Request.GetQuery(includeDeleted: includeDeleted, fields: fields)
        )
    }

    public func update(
        _ query: GoogleDriveContracts.API.Files.Comments.Request.UpdateQuery,
        _ request: GoogleDriveContracts.API.Files.Comments.Request.Update
    ) async throws(Google.Drive.Failure) -> Google.Drive.Comment {
        try await self.contract.files.comments.update(fileId: self.fileId, commentId: self.commentId, query, request)
    }

    public func delete() async throws(Google.Drive.Failure) { try await self.contract.files.comments.delete(fileId: self.fileId, commentId: self.commentId) }
}
