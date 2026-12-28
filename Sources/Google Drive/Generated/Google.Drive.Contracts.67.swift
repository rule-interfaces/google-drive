public import Google_Drive_Types

extension Google.Drive.Path.File {
    public struct Approval: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
        package let approvalId: String
    }
}

extension Google.Drive.Path.File {
    public func approval(_ approvalId: String) -> Google.Drive.Path.File.Approval { .init(contract: contract, fileId: fileId, approvalId: approvalId) }
}

extension Google.Drive.Path.File.Approval {
    public func approve(
        _ query: GoogleDriveContracts.API.Files.Approvals.Request.ApproveQuery,
        _ request: GoogleDriveContracts.API.Files.Approvals.Request.Approve
    ) async throws(Google.Drive.Failure) -> Google.Drive.Approval {
        try await self.contract.files.approvals.approve(fileId: self.fileId, approvalId: self.approvalId, query, request)
    }

    public func cancel(
        _ query: GoogleDriveContracts.API.Files.Approvals.Request.CancelQuery,
        _ request: GoogleDriveContracts.API.Files.Approvals.Request.Cancel
    ) async throws(Google.Drive.Failure) -> Google.Drive.Approval {
        try await self.contract.files.approvals.cancel(fileId: self.fileId, approvalId: self.approvalId, query, request)
    }

    public func comment(
        _ query: GoogleDriveContracts.API.Files.Approvals.Request.CommentQuery,
        _ request: GoogleDriveContracts.API.Files.Approvals.Request.Comment
    ) async throws(Google.Drive.Failure) -> Google.Drive.Approval {
        try await self.contract.files.approvals.comment(fileId: self.fileId, approvalId: self.approvalId, query, request)
    }

    public func decline(
        _ query: GoogleDriveContracts.API.Files.Approvals.Request.DeclineQuery,
        _ request: GoogleDriveContracts.API.Files.Approvals.Request.Decline
    ) async throws(Google.Drive.Failure) -> Google.Drive.Approval {
        try await self.contract.files.approvals.decline(fileId: self.fileId, approvalId: self.approvalId, query, request)
    }

    public func get(fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.Approval {
        try await self.contract.files.approvals.get(fileId: self.fileId, approvalId: self.approvalId, GoogleDriveContracts.API.Files.Approvals.Request.GetQuery(fields: fields))
    }

    public func reassign(
        _ query: GoogleDriveContracts.API.Files.Approvals.Request.ReassignQuery,
        _ request: GoogleDriveContracts.API.Files.Approvals.Request.Reassign
    ) async throws(Google.Drive.Failure) -> Google.Drive.Approval {
        try await self.contract.files.approvals.reassign(fileId: self.fileId, approvalId: self.approvalId, query, request)
    }
}
