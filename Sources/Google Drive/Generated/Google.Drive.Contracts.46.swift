public import Coder
public import Google_Drive_Types
public import IETF_RFC_3339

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
        requestId: String,
        fields: String? = nil,
        backgroundImageFile: GoogleDriveContracts.API.Drives.Request.Create.BackgroundImageFile? = nil,
        backgroundImageLink: String? = nil,
        capabilities: GoogleDriveContracts.API.Drives.Request.Create.Capabilities? = nil,
        colorRgb: String? = nil,
        createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        hidden: Bool? = nil,
        id: String? = nil,
        kind: String? = nil,
        name: String? = nil,
        orgUnitId: String? = nil,
        restrictions: GoogleDriveContracts.API.Drives.Request.Create.Restrictions? = nil,
        themeId: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.Drive {
        try await self.contract.drives.create(
            GoogleDriveContracts.API.Drives.Request.CreateQuery(requestId: requestId, fields: fields),
            GoogleDriveContracts.API.Drives.Request.Create(
                backgroundImageFile: backgroundImageFile,
                backgroundImageLink: backgroundImageLink,
                capabilities: capabilities,
                colorRgb: colorRgb,
                createdTime: createdTime,
                hidden: hidden,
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
