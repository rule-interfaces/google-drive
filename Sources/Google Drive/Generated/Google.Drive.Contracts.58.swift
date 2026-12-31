public import Coder
public import Google_Drive_Types
public import IETF_RFC_3339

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
        reviewerEmails: [String],
        fields: String? = nil,
        dueTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        fileContentChangeBehavior: GoogleDriveContracts.API.Files.Approvals.Request.Start.FileContentChangeBehavior? = nil,
        lockFile: Bool? = nil,
        message: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.Approval {
        try await self.contract.files.approvals.start(
            fileId: self.fileId,
            GoogleDriveContracts.API.Files.Approvals.Request.StartQuery(fields: fields),
            GoogleDriveContracts.API.Files.Approvals.Request.Start(
                reviewerEmails: reviewerEmails,
                dueTime: dueTime,
                fileContentChangeBehavior: fileContentChangeBehavior,
                lockFile: lockFile,
                message: message
            )
        )
    }
}
