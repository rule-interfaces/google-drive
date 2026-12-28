public import Google_Drive_Types

extension Google.Drive.Path.File {
    public struct AccessProposal: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
        package let proposalId: String
    }
}

extension Google.Drive.Path.File {
    public func accessProposal(_ proposalId: String) -> Google.Drive.Path.File.AccessProposal { .init(contract: contract, fileId: fileId, proposalId: proposalId) }
}

extension Google.Drive.Path.File.AccessProposal {
    public func get(fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.AccessProposal {
        try await self.contract.files.accessproposals.get(fileId: self.fileId, proposalId: self.proposalId, GoogleDriveContracts.API.Files.Accessproposals.Request.GetQuery(fields: fields))
    }

    public func resolve(
        action: GoogleDriveContracts.API.Files.Accessproposals.Request.Resolve.Action,
        role: [String]? = nil,
        sendNotification: Bool? = nil,
        view: String? = nil
    ) async throws(Google.Drive.Failure) {
        try await self.contract.files.accessproposals.resolve(
            fileId: self.fileId,
            proposalId: self.proposalId,
            GoogleDriveContracts.API.Files.Accessproposals.Request.Resolve(action: action, role: role, sendNotification: sendNotification, view: view)
        )
    }
}
