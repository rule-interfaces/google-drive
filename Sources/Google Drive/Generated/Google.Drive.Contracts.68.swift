public import Coder
public import Google_Drive_Types
public import IETF_RFC_3339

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
        fields: String? = nil,
        anchor: String? = nil,
        assigneeEmailAddress: String? = nil,
        author: Google.Drive.User? = nil,
        content: String? = nil,
        createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deleted: Bool? = nil,
        htmlContent: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        mentionedEmailAddresses: [String]? = nil,
        modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        quotedFileContent: GoogleDriveContracts.API.Files.Comments.Request.Update.QuotedFileContent? = nil,
        replies: [Google.Drive.Reply]? = nil,
        resolved: Bool? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.Comment {
        try await self.contract.files.comments.update(
            fileId: self.fileId,
            commentId: self.commentId,
            GoogleDriveContracts.API.Files.Comments.Request.UpdateQuery(fields: fields),
            GoogleDriveContracts.API.Files.Comments.Request.Update(
                anchor: anchor,
                assigneeEmailAddress: assigneeEmailAddress,
                author: author,
                content: content,
                createdTime: createdTime,
                deleted: deleted,
                htmlContent: htmlContent,
                id: id,
                kind: kind,
                mentionedEmailAddresses: mentionedEmailAddresses,
                modifiedTime: modifiedTime,
                quotedFileContent: quotedFileContent,
                replies: replies,
                resolved: resolved
            )
        )
    }

    public func delete() async throws(Google.Drive.Failure) { try await self.contract.files.comments.delete(fileId: self.fileId, commentId: self.commentId) }
}
