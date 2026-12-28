public import Google_Drive_Types

extension Google.Drive.Path.Resumable {
    public struct Files: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path.Resumable {
    public var files: Google.Drive.Path.Resumable.Files { .init(contract: contract) }
}
