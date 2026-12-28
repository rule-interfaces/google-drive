public import Byte
public import Google_Drive_Types

extension Google.Drive.Path.File {
    public struct Export: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
    }
}

extension Google.Drive.Path.File {
    public var export: Google.Drive.Path.File.Export { .init(contract: contract, fileId: fileId) }
}

extension Google.Drive.Path.File.Export {
    public func get(mimeType: String) async throws(Google.Drive.Failure) -> [Byte] {
        try await self.contract.files.export.get(fileId: self.fileId, GoogleDriveContracts.API.Files.Export.Request.GetQuery(mimeType: mimeType))
    }
}
