public import Google_Drive_Types

extension Google.Drive.Path {
    public struct About: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path {
    public var about: Google.Drive.Path.About { .init(contract: contract) }
}

extension Google.Drive.Path.About {
    public func get(fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.About {
        try await self.contract.about.get(GoogleDriveContracts.API.About.Request.GetQuery(fields: fields))
    }
}
