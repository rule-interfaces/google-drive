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
    public func media(
        _ query: GoogleDriveContracts.API.Files.Revisions.Download.Request.MediaQuery,
        _ headers: GoogleDriveContracts.API.Files.Revisions.Download.Request.MediaHeaders
    ) async throws(Google.Drive.Failure) -> [Byte] {
        try await self.contract.files.revisions.download.media(fileId: self.fileId, revisionId: self.revisionId, query, headers).body
    }

    public func mediaReply(
        _ query: GoogleDriveContracts.API.Files.Revisions.Download.Request.MediaQuery,
        _ headers: GoogleDriveContracts.API.Files.Revisions.Download.Request.MediaHeaders
    ) async throws(Google.Drive.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]> {
        try await self.contract.files.revisions.download.media(fileId: self.fileId, revisionId: self.revisionId, query, headers)
    }
}
