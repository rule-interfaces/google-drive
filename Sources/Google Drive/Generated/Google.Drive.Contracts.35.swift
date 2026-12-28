public import Google_Drive_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.Drive.Path.Files {
    public struct Resumable: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path.Files {
    public var resumable: Google.Drive.Path.Files.Resumable { .init(contract: contract) }
}

extension Google.Drive.Path.Files.Resumable {
    public func create(
        _ query: GoogleDriveContracts.API.Files.Resumable.Request.CreateQuery,
        _ headers: GoogleDriveContracts.API.Files.Resumable.Request.CreateHeaders,
        _ request: GoogleDriveContracts.API.Files.Resumable.Request.Create
    ) async throws(Google.Drive.Failure) {
        _ = try await self.contract.files.resumable.create(query, headers, request)
    }

    public func createReply(
        _ query: GoogleDriveContracts.API.Files.Resumable.Request.CreateQuery,
        _ headers: GoogleDriveContracts.API.Files.Resumable.Request.CreateHeaders,
        _ request: GoogleDriveContracts.API.Files.Resumable.Request.Create
    ) async throws(Google.Drive.Failure) -> HTTP.Reply.Message<GoogleDriveContracts.API.Files.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.files.resumable.create(query, headers, request)
    }
}
