public import Google_Drive_Types

extension Google.Drive.Path {
    public struct Channels: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path {
    public var channels: Google.Drive.Path.Channels { .init(contract: contract) }
}
