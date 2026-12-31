public import Byte
public import Google_Drive_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.Drive.Path.File.Revision {
    public struct Download: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
        package let revisionId: String
    }
}

extension Google.Drive.Path.File.Revision {
    public var download: Google.Drive.Path.File.Revision.Download { .init(contract: contract, fileId: fileId, revisionId: revisionId) }
}

extension Google.Drive.Path.File.Revision.Download {
    public func media(acknowledgeAbuse: Bool? = nil, range: String? = nil) async throws(Google.Drive.Failure) -> [Byte] {
        try await self.contract.files.revisions.download.media(
            fileId: self.fileId,
            revisionId: self.revisionId,
            GoogleDriveContracts.API.Files.Revisions.Download.Request.MediaQuery(acknowledgeAbuse: acknowledgeAbuse),
            GoogleDriveContracts.API.Files.Revisions.Download.Request.MediaHeaders(range: range)
        ).body
    }

    public func mediaReply(acknowledgeAbuse: Bool? = nil, range: String? = nil) async throws(Google.Drive.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]> {
        try await self.contract.files.revisions.download.media(
            fileId: self.fileId,
            revisionId: self.revisionId,
            GoogleDriveContracts.API.Files.Revisions.Download.Request.MediaQuery(acknowledgeAbuse: acknowledgeAbuse),
            GoogleDriveContracts.API.Files.Revisions.Download.Request.MediaHeaders(range: range)
        )
    }
}
