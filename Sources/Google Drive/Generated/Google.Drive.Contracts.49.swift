public import Google_Drive_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension Google.Drive.Path.Resumable.Files {
    public struct Create: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path.Resumable.Files {
    public var create: Google.Drive.Path.Resumable.Files.Create { .init(contract: contract) }
}

extension Google.Drive.Path.Resumable.Files.Create {
    public func send(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleDriveContracts.API.Resumable.Files.Create.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Drive.Failure) -> GoogleDriveContracts.API.Resumable.Files.Create.Reply.SendReply {
        try await self.contract.resumable.files.create.send(url: url, headers, request).body
    }

    public func sendReply(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleDriveContracts.API.Resumable.Files.Create.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.Drive.Failure) -> HTTP.Reply.Message<GoogleDriveContracts.API.Resumable.Files.Create.Reply.SendHeaders, GoogleDriveContracts.API.Resumable.Files.Create.Reply.SendReply> {
        try await self.contract.resumable.files.create.send(url: url, headers, request)
    }
}
