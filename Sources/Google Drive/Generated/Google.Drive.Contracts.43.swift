public import Google_Drive_Types

extension Google.Drive.Path.Changes {
    public struct Watch: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path.Changes {
    public var watch: Google.Drive.Path.Changes.Watch { .init(contract: contract) }
}

extension Google.Drive.Path.Changes.Watch {
    public func create(
        _ query: GoogleDriveContracts.API.Changes.Watch.Request.CreateQuery,
        _ request: GoogleDriveContracts.API.Changes.Watch.Request.Create
    ) async throws(Google.Drive.Failure) -> Google.Drive.Channel {
        try await self.contract.changes.watch.create(query, request)
    }
}
