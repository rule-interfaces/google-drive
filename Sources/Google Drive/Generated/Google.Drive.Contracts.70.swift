public import Google_Drive_Types

extension Google.Drive.Path.File.Comment {
    public struct Reply: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
        package let commentId: String
        package let replyId: String
    }
}

extension Google.Drive.Path.File.Comment {
    public func reply(_ replyId: String) -> Google.Drive.Path.File.Comment.Reply { .init(contract: contract, fileId: fileId, commentId: commentId, replyId: replyId) }
}

extension Google.Drive.Path.File.Comment.Reply {
    public func get(includeDeleted: Bool? = nil, fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.Reply {
        try await self.contract.files.comments.replies.get(
            fileId: self.fileId,
            commentId: self.commentId,
            replyId: self.replyId,
            GoogleDriveContracts.API.Files.Comments.Replies.Request.GetQuery(includeDeleted: includeDeleted, fields: fields)
        )
    }

    public func update(
        _ query: GoogleDriveContracts.API.Files.Comments.Replies.Request.UpdateQuery,
        _ request: GoogleDriveContracts.API.Files.Comments.Replies.Request.Update
    ) async throws(Google.Drive.Failure) -> Google.Drive.Reply {
        try await self.contract.files.comments.replies.update(fileId: self.fileId, commentId: self.commentId, replyId: self.replyId, query, request)
    }

    public func delete() async throws(Google.Drive.Failure) { try await self.contract.files.comments.replies.delete(fileId: self.fileId, commentId: self.commentId, replyId: self.replyId) }
}
