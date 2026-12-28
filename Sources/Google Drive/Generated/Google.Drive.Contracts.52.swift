public import Google_Drive_Types

extension Google.Drive.Path {
    public struct Teamdrives: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path {
    public var teamdrives: Google.Drive.Path.Teamdrives { .init(contract: contract) }
}

extension Google.Drive.Path.Teamdrives {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        q: String? = nil,
        useDomainAdminAccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.TeamDriveList {
        try await self.contract.teamdrives.list(
            GoogleDriveContracts.API.Teamdrives.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, q: q, useDomainAdminAccess: useDomainAdminAccess, fields: fields)
        )
    }

    public func create(
        _ query: GoogleDriveContracts.API.Teamdrives.Request.CreateQuery,
        _ request: GoogleDriveContracts.API.Teamdrives.Request.Create
    ) async throws(Google.Drive.Failure) -> Google.Drive.TeamDrive {
        try await self.contract.teamdrives.create(query, request)
    }
}
