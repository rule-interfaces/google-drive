public import Coder
public import Google_Drive_Types
public import IETF_RFC_3339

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
        requestId: String,
        fields: String? = nil,
        backgroundImageFile: GoogleDriveContracts.API.Teamdrives.Request.Create.BackgroundImageFile? = nil,
        backgroundImageLink: String? = nil,
        capabilities: GoogleDriveContracts.API.Teamdrives.Request.Create.Capabilities? = nil,
        colorRgb: String? = nil,
        createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        kind: String? = nil,
        name: String? = nil,
        orgUnitId: String? = nil,
        restrictions: GoogleDriveContracts.API.Teamdrives.Request.Create.Restrictions? = nil,
        themeId: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.TeamDrive {
        try await self.contract.teamdrives.create(
            GoogleDriveContracts.API.Teamdrives.Request.CreateQuery(requestId: requestId, fields: fields),
            GoogleDriveContracts.API.Teamdrives.Request.Create(
                backgroundImageFile: backgroundImageFile,
                backgroundImageLink: backgroundImageLink,
                capabilities: capabilities,
                colorRgb: colorRgb,
                createdTime: createdTime,
                id: id,
                kind: kind,
                name: name,
                orgUnitId: orgUnitId,
                restrictions: restrictions,
                themeId: themeId
            )
        )
    }
}
