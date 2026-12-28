public import Google_Drive_Types

extension Google.Drive.Path {
    public struct Apps: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path {
    public var apps: Google.Drive.Path.Apps { .init(contract: contract) }
}

extension Google.Drive.Path.Apps {
    public func list(
        appFilterExtensions: String? = nil,
        appFilterMimeTypes: String? = nil,
        languageCode: String? = nil,
        fields: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.AppList {
        try await self.contract.apps.list(
            GoogleDriveContracts.API.Apps.Request.ListQuery(appFilterExtensions: appFilterExtensions, appFilterMimeTypes: appFilterMimeTypes, languageCode: languageCode, fields: fields)
        )
    }
}
