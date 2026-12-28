public import Google_Drive_Types

extension Google.Drive.Path {
    public struct Operations: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path {
    public var operations: Google.Drive.Path.Operations { .init(contract: contract) }
}
