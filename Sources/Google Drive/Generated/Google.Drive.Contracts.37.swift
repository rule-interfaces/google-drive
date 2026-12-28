public import Google_Drive_Types

extension Google.Drive.Path.Files {
    public struct GenerateCseToken: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path.Files {
    public var generateCseToken: Google.Drive.Path.Files.GenerateCseToken { .init(contract: contract) }
}

extension Google.Drive.Path.Files.GenerateCseToken {
    public func get(fileId: String? = nil, parent: String? = nil, fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.GenerateCseTokenResponse {
        try await self.contract.files.generateCseToken.get(GoogleDriveContracts.API.Files.GenerateCseToken.Request.GetQuery(fileId: fileId, parent: parent, fields: fields))
    }
}
