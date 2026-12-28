public import Google_Drive_Types

extension Google.Drive {
    public struct Path: Sendable {
        package let contract: GoogleDriveContracts.API

        public init(_ api: GoogleDriveContracts.API) { contract = api }
    }
}
