public import Coder
public import Google_Drive_Types
public import IETF_RFC_3339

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
        try await self.contract.files.comments.replies.create(
            fileId: self.fileId,
            commentId: self.commentId,
            GoogleDriveContracts.API.Files.Comments.Replies.Request.CreateQuery(fields: fields),
            GoogleDriveContracts.API.Files.Comments.Replies.Request.Create(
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
}
