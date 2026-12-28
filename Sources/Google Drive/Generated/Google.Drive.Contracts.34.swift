public import Google_Drive_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Google.Drive.Path.Files {
    public struct Upload: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path.Files {
    public var upload: Google.Drive.Path.Files.Upload { .init(contract: contract) }
}

extension Google.Drive.Path.Files.Upload {
    public func multipart(
        _ query: GoogleDriveContracts.API.Files.Upload.Request.MultipartQuery,
        _ request: HTTP.Body.Multipart.Related<Google.Drive.File>
    ) async throws(Google.Drive.Failure) -> Google.Drive.File {
        try await self.contract.files.upload.multipart(query, request)
    }

    public func create(_ query: GoogleDriveContracts.API.Files.Upload.Request.CreateQuery, _ request: HTTP.Body.Media) async throws(Google.Drive.Failure) -> Google.Drive.File {
        try await self.contract.files.upload.create(query, request)
    }
}
