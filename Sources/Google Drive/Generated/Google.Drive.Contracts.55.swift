public import Byte
public import Google_Drive_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.Drive.Path.File {
    public struct Download: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
    }
}

extension Google.Drive.Path.File {
    public var download: Google.Drive.Path.File.Download { .init(contract: contract, fileId: fileId) }
}

extension Google.Drive.Path.File.Download {
    public func media(
        _ query: GoogleDriveContracts.API.Files.Download.Request.MediaQuery,
        _ headers: GoogleDriveContracts.API.Files.Download.Request.MediaHeaders
    ) async throws(Google.Drive.Failure) -> [Byte] {
        try await self.contract.files.download.media(fileId: self.fileId, query, headers).body
    }

    public func mediaReply(
        _ query: GoogleDriveContracts.API.Files.Download.Request.MediaQuery,
        _ headers: GoogleDriveContracts.API.Files.Download.Request.MediaHeaders
    ) async throws(Google.Drive.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]> {
        try await self.contract.files.download.media(fileId: self.fileId, query, headers)
    }
}
