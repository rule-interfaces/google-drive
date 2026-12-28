public import Google_Drive_Types

extension Google.Drive.Path.Files {
    public struct Trash: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path.Files {
    public var trash: Google.Drive.Path.Files.Trash { .init(contract: contract) }
}

extension Google.Drive.Path.Files.Trash {
    public func empty(driveId: String? = nil, enforceSingleParent: Bool? = nil) async throws(Google.Drive.Failure) {
        try await self.contract.files.trash.empty(GoogleDriveContracts.API.Files.Trash.Request.EmptyQuery(driveId: driveId, enforceSingleParent: enforceSingleParent))
    }
}
