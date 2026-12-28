public import Google_Drive_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension Google.Drive.Path.Resumable.Files {
    public struct Update: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path.Resumable.Files {
    public var update: Google.Drive.Path.Resumable.Files.Update { .init(contract: contract) }
}

extension Google.Drive.Path.Resumable.Files.Update {
    public func send(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleDriveContracts.API.Resumable.Files.Update.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Drive.Failure) -> GoogleDriveContracts.API.Resumable.Files.Update.Reply.SendReply {
        try await self.contract.resumable.files.update.send(url: url, headers, request).body
    }

    public func sendReply(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleDriveContracts.API.Resumable.Files.Update.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Drive.Failure) -> HTTP.Reply.Message<GoogleDriveContracts.API.Resumable.Files.Update.Reply.SendHeaders, GoogleDriveContracts.API.Resumable.Files.Update.Reply.SendReply> {
        try await self.contract.resumable.files.update.send(url: url, headers, request)
    }
}
