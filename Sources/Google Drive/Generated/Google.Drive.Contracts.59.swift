public import Coder
public import Google_Drive_Types
public import IETF_RFC_3339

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
        quotedFileContent: GoogleDriveContracts.API.Files.Comments.Request.Create.QuotedFileContent? = nil,
        replies: [Google.Drive.Reply]? = nil,
        resolved: Bool? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.Comment {
        try await self.contract.files.comments.create(
            fileId: self.fileId,
            GoogleDriveContracts.API.Files.Comments.Request.CreateQuery(fields: fields),
            GoogleDriveContracts.API.Files.Comments.Request.Create(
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
}
