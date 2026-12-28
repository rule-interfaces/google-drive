public import Google_Drive_Types

extension Google.Drive.Path {
    public struct Operation: Sendable {
        package let contract: GoogleDriveContracts.API
        package let name: String
    }
}

extension Google.Drive.Path {
    public func operation(_ name: String) -> Google.Drive.Path.Operation { .init(contract: contract, name: name) }
}

extension Google.Drive.Path.Operation {
    public func get(fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.Operation {
        try await self.contract.operations.get(name: self.name, GoogleDriveContracts.API.Operations.Request.GetQuery(fields: fields))
    }
}
