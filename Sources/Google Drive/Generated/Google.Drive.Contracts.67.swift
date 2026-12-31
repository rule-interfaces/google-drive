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
    public func approve(fields: String? = nil, message: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.Approval {
        try await self.contract.files.approvals.approve(
            fileId: self.fileId,
            approvalId: self.approvalId,
            GoogleDriveContracts.API.Files.Approvals.Request.ApproveQuery(fields: fields),
            GoogleDriveContracts.API.Files.Approvals.Request.Approve(message: message)
        )
    }

    public func cancel(fields: String? = nil, message: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.Approval {
        try await self.contract.files.approvals.cancel(
            fileId: self.fileId,
            approvalId: self.approvalId,
            GoogleDriveContracts.API.Files.Approvals.Request.CancelQuery(fields: fields),
            GoogleDriveContracts.API.Files.Approvals.Request.Cancel(message: message)
        )
    }

    public func comment(message: String, fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.Approval {
        try await self.contract.files.approvals.comment(
            fileId: self.fileId,
            approvalId: self.approvalId,
            GoogleDriveContracts.API.Files.Approvals.Request.CommentQuery(fields: fields),
            GoogleDriveContracts.API.Files.Approvals.Request.Comment(message: message)
        )
    }

    public func decline(fields: String? = nil, message: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.Approval {
        try await self.contract.files.approvals.decline(
            fileId: self.fileId,
            approvalId: self.approvalId,
            GoogleDriveContracts.API.Files.Approvals.Request.DeclineQuery(fields: fields),
            GoogleDriveContracts.API.Files.Approvals.Request.Decline(message: message)
        )
    }

    public func get(fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.Approval {
        try await self.contract.files.approvals.get(fileId: self.fileId, approvalId: self.approvalId, GoogleDriveContracts.API.Files.Approvals.Request.GetQuery(fields: fields))
    }

    public func reassign(
        fields: String? = nil,
        addReviewers: [Google.Drive.AddReviewer]? = nil,
        message: String? = nil,
        replaceReviewers: [Google.Drive.ReplaceReviewer]? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.Approval {
        try await self.contract.files.approvals.reassign(
            fileId: self.fileId,
            approvalId: self.approvalId,
            GoogleDriveContracts.API.Files.Approvals.Request.ReassignQuery(fields: fields),
            GoogleDriveContracts.API.Files.Approvals.Request.Reassign(addReviewers: addReviewers, message: message, replaceReviewers: replaceReviewers)
        )
    }
}
