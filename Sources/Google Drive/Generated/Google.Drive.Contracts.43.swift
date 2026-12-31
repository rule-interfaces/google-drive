public import Coder
public import Google_Drive_Types

extension Google.Drive.Path.Changes {
    public struct Watch: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path.Changes {
    public var watch: Google.Drive.Path.Changes.Watch { .init(contract: contract) }
}

extension Google.Drive.Path.Changes.Watch {
    public func create(
        pageToken: String,
        driveId: String? = nil,
        includeCorpusRemovals: Bool? = nil,
        includeItemsFromAllDrives: Bool? = nil,
        includeLabels: String? = nil,
        includePermissionsForView: String? = nil,
        includeRemoved: Bool? = nil,
        includeTeamDriveItems: Bool? = nil,
        pageSize: Int32? = nil,
        restrictToMyDrive: Bool? = nil,
        spaces: String? = nil,
        supportsAllDrives: Bool? = nil,
        supportsTeamDrives: Bool? = nil,
        teamDriveId: String? = nil,
        fields: String? = nil,
        address: String? = nil,
        expiration: Coder::Coder.Text<Int64>? = nil,
        id: String? = nil,
        kind: String? = nil,
        params: [String: String]? = nil,
        payload: Bool? = nil,
        resourceId: String? = nil,
        resourceUri: String? = nil,
        token: String? = nil,
        type: String? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.Channel {
        try await self.contract.changes.watch.create(
            GoogleDriveContracts.API.Changes.Watch.Request.CreateQuery(
                pageToken: pageToken,
                driveId: driveId,
                includeCorpusRemovals: includeCorpusRemovals,
                includeItemsFromAllDrives: includeItemsFromAllDrives,
                includeLabels: includeLabels,
                includePermissionsForView: includePermissionsForView,
                includeRemoved: includeRemoved,
                includeTeamDriveItems: includeTeamDriveItems,
                pageSize: pageSize,
                restrictToMyDrive: restrictToMyDrive,
                spaces: spaces,
                supportsAllDrives: supportsAllDrives,
                supportsTeamDrives: supportsTeamDrives,
                teamDriveId: teamDriveId,
                fields: fields
            ),
            GoogleDriveContracts.API.Changes.Watch.Request.Create(
                address: address,
                expiration: expiration,
                id: id,
                kind: kind,
                params: params,
                payload: payload,
                resourceId: resourceId,
                resourceUri: resourceUri,
                token: token,
                type: type
            )
        )
    }
}
