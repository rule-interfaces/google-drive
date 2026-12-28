public import Google_Drive_Types

extension Google.Drive.Path.File.Comment {
    public struct Replies: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
        package let commentId: String
    }
}

extension Google.Drive.Path.File.Comment {
    public var replies: Google.Drive.Path.File.Comment.Replies { .init(contract: contract, fileId: fileId, commentId: commentId) }
}

extension Google.Drive.Path.File.Comment.Replies {
    public func list(includeDeleted: Bool? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.ReplyList {
        try await self.contract.files.comments.replies.list(
            fileId: self.fileId,
            commentId: self.commentId,
            GoogleDriveContracts.API.Files.Comments.Replies.Request.ListQuery(includeDeleted: includeDeleted, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        _ query: GoogleDriveContracts.API.Files.Comments.Replies.Request.CreateQuery,
        _ request: GoogleDriveContracts.API.Files.Comments.Replies.Request.Create
    ) async throws(Google.Drive.Failure) -> Google.Drive.Reply {
        try await self.contract.files.comments.replies.create(fileId: self.fileId, commentId: self.commentId, query, request)
    }
}
