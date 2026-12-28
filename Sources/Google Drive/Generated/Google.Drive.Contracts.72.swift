public import Google_Drive_Types

extension Google.Drive.Path {
    public struct App: Sendable {
        package let contract: GoogleDriveContracts.API
        package let appId: String
    }
}

extension Google.Drive.Path {
    public func app(_ appId: String) -> Google.Drive.Path.App { .init(contract: contract, appId: appId) }
}

extension Google.Drive.Path.App {
    public func get(fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.App {
        try await self.contract.apps.get(appId: self.appId, GoogleDriveContracts.API.Apps.Request.GetQuery(fields: fields))
    }
}
