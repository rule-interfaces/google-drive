public import Coder
public import Google_Drive_Types
public import IETF_RFC_3339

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
        fields: String? = nil,
        action: String? = nil,
        assigneeEmailAddress: String? = nil,
        author: Google.Drive.User? = nil,
        content: String? = nil,
        createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deleted: Bool? = nil,
        htmlContent: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        mentionedEmailAddresses: [String]? = nil,
        modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.Reply {
        try await self.contract.files.comments.replies.update(
            fileId: self.fileId,
            commentId: self.commentId,
            replyId: self.replyId,
            GoogleDriveContracts.API.Files.Comments.Replies.Request.UpdateQuery(fields: fields),
            GoogleDriveContracts.API.Files.Comments.Replies.Request.Update(
                action: action,
                assigneeEmailAddress: assigneeEmailAddress,
                author: author,
                content: content,
                createdTime: createdTime,
                deleted: deleted,
                htmlContent: htmlContent,
                id: id,
                kind: kind,
                mentionedEmailAddresses: mentionedEmailAddresses,
                modifiedTime: modifiedTime
            )
        )
    }

    public func delete() async throws(Google.Drive.Failure) { try await self.contract.files.comments.replies.delete(fileId: self.fileId, commentId: self.commentId, replyId: self.replyId) }
}
