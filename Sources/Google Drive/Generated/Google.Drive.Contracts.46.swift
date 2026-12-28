public import Google_Drive_Types

extension Google.Drive.Path {
    public struct Drives: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path {
    public var drives: Google.Drive.Path.Drives { .init(contract: contract) }
}

extension Google.Drive.Path.Drives {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        q: String? = nil,
        useDomainAdminAccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.DriveList {
        try await self.contract.drives.list(
            GoogleDriveContracts.API.Drives.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, q: q, useDomainAdminAccess: useDomainAdminAccess, fields: fields)
        )
    }

    public func create(
        _ query: GoogleDriveContracts.API.Drives.Request.CreateQuery,
        _ request: GoogleDriveContracts.API.Drives.Request.Create
    ) async throws(Google.Drive.Failure) -> Google.Drive.Drive {
        try await self.contract.drives.create(query, request)
    }
}
