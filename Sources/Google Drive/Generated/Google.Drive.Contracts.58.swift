public import Google_Drive_Types

extension Google.Drive.Path.File {
    public struct Approvals: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
    }
}

extension Google.Drive.Path.File {
    public var approvals: Google.Drive.Path.File.Approvals { .init(contract: contract, fileId: fileId) }
}

extension Google.Drive.Path.File.Approvals {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.ApprovalList {
        try await self.contract.files.approvals.list(fileId: self.fileId, GoogleDriveContracts.API.Files.Approvals.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields))
    }

    public func start(
        _ query: GoogleDriveContracts.API.Files.Approvals.Request.StartQuery,
        _ request: GoogleDriveContracts.API.Files.Approvals.Request.Start
    ) async throws(Google.Drive.Failure) -> Google.Drive.Approval {
        try await self.contract.files.approvals.start(fileId: self.fileId, query, request)
    }
}
