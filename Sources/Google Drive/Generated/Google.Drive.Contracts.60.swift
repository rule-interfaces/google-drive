public import Google_Drive_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.Drive.Path.File {
    public struct Resumable: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
    }
}

extension Google.Drive.Path.File {
    public var resumable: Google.Drive.Path.File.Resumable { .init(contract: contract, fileId: fileId) }
}

extension Google.Drive.Path.File.Resumable {
    public func update(
        _ query: GoogleDriveContracts.API.Files.Resumable.Request.UpdateQuery,
        _ headers: GoogleDriveContracts.API.Files.Resumable.Request.UpdateHeaders,
        _ request: GoogleDriveContracts.API.Files.Resumable.Request.Update
    ) async throws(Google.Drive.Failure) {
        _ = try await self.contract.files.resumable.update(fileId: self.fileId, query, headers, request)
    }

    public func updateReply(
        _ query: GoogleDriveContracts.API.Files.Resumable.Request.UpdateQuery,
        _ headers: GoogleDriveContracts.API.Files.Resumable.Request.UpdateHeaders,
        _ request: GoogleDriveContracts.API.Files.Resumable.Request.Update
    ) async throws(Google.Drive.Failure) -> HTTP.Reply.Message<GoogleDriveContracts.API.Files.Resumable.Reply.UpdateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.files.resumable.update(fileId: self.fileId, query, headers, request)
    }
}
