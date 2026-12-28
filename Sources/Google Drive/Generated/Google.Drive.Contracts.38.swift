public import Google_Drive_Types

extension Google.Drive.Path.Files {
    public struct GenerateIds: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path.Files {
    public var generateIds: Google.Drive.Path.Files.GenerateIds { .init(contract: contract) }
}

extension Google.Drive.Path.Files.GenerateIds {
    public func get(count: Int32? = nil, space: String? = nil, type: String? = nil, fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.GeneratedIds {
        try await self.contract.files.generateIds.get(GoogleDriveContracts.API.Files.GenerateIds.Request.GetQuery(count: count, space: space, type: type, fields: fields))
    }
}
