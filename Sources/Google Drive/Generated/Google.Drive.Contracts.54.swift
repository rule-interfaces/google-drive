public import Google_Drive_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Google.Drive.Path.File {
    public struct Upload: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
    }
}

extension Google.Drive.Path.File {
    public var upload: Google.Drive.Path.File.Upload { .init(contract: contract, fileId: fileId) }
}

extension Google.Drive.Path.File.Upload {
    public func multipart(
        _ query: GoogleDriveContracts.API.Files.Upload.Request.MultipartFileIdQuery,
        _ request: HTTP.Body.Multipart.Related<Google.Drive.File>
    ) async throws(Google.Drive.Failure) -> Google.Drive.File {
        try await self.contract.files.upload.multipart(fileId: self.fileId, query, request)
    }

    public func update(_ query: GoogleDriveContracts.API.Files.Upload.Request.UpdateQuery, _ request: HTTP.Body.Media) async throws(Google.Drive.Failure) -> Google.Drive.File {
        try await self.contract.files.upload.update(fileId: self.fileId, query, request)
    }
}
