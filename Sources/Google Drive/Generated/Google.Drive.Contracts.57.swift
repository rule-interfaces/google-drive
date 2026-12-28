public import Google_Drive_Types

extension Google.Drive.Path.File {
    public struct Accessproposals: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
    }
}

extension Google.Drive.Path.File {
    public var accessproposals: Google.Drive.Path.File.Accessproposals { .init(contract: contract, fileId: fileId) }
}

extension Google.Drive.Path.File.Accessproposals {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.ListAccessProposalsResponse {
        try await self.contract.files.accessproposals.list(
            fileId: self.fileId,
            GoogleDriveContracts.API.Files.Accessproposals.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
