public import Google_Drive_Types

extension Google.Drive.Path {
    public struct Resumable: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path {
    public var resumable: Google.Drive.Path.Resumable { .init(contract: contract) }
}
