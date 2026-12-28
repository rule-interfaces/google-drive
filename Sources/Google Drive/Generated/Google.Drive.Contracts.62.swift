public import Google_Drive_Types

extension Google.Drive.Path.File {
    public struct ListLabels: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
    }
}

extension Google.Drive.Path.File {
    public var listLabels: Google.Drive.Path.File.ListLabels { .init(contract: contract, fileId: fileId) }
}

extension Google.Drive.Path.File.ListLabels {
    public func get(maxResults: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.LabelList {
        try await self.contract.files.listLabels.get(fileId: self.fileId, GoogleDriveContracts.API.Files.ListLabels.Request.GetQuery(maxResults: maxResults, pageToken: pageToken, fields: fields))
    }
}
