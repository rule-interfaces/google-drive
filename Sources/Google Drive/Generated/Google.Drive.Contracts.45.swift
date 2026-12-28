public import Coder
public import Google_Drive_Types

extension Google.Drive.Path.Channels {
    public struct Stop: Sendable {
        package let contract: GoogleDriveContracts.API
    }
}

extension Google.Drive.Path.Channels {
    public var stop: Google.Drive.Path.Channels.Stop { .init(contract: contract) }
}

extension Google.Drive.Path.Channels.Stop {
    public func create(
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
    ) async throws(Google.Drive.Failure) {
        try await self.contract.channels.stop.create(
            GoogleDriveContracts.API.Channels.Stop.Request.Create(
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
