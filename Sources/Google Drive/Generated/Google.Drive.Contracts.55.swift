public import Byte
public import Google_Drive_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.Drive.Path.File {
    public struct Download: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
    }
}

extension Google.Drive.Path.File {
    public var download: Google.Drive.Path.File.Download { .init(contract: contract, fileId: fileId) }
}

extension Google.Drive.Path.File.Download {
    public func media(
        acknowledgeAbuse: Bool? = nil,
        includeLabels: String? = nil,
        includePermissionsForView: String? = nil,
        supportsAllDrives: Bool? = nil,
        supportsTeamDrives: Bool? = nil,
        range: String? = nil
    ) async throws(Google.Drive.Failure) -> [Byte] {
        try await self.contract.files.download.media(
            fileId: self.fileId,
            GoogleDriveContracts.API.Files.Download.Request.MediaQuery(
                acknowledgeAbuse: acknowledgeAbuse,
                includeLabels: includeLabels,
                includePermissionsForView: includePermissionsForView,
                supportsAllDrives: supportsAllDrives,
                supportsTeamDrives: supportsTeamDrives
            ),
            GoogleDriveContracts.API.Files.Download.Request.MediaHeaders(range: range)
        ).body
    }

    public func mediaReply(
        acknowledgeAbuse: Bool? = nil,
        includeLabels: String? = nil,
        includePermissionsForView: String? = nil,
        supportsAllDrives: Bool? = nil,
        supportsTeamDrives: Bool? = nil,
        range: String? = nil
    ) async throws(Google.Drive.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]> {
        try await self.contract.files.download.media(
            fileId: self.fileId,
            GoogleDriveContracts.API.Files.Download.Request.MediaQuery(
                acknowledgeAbuse: acknowledgeAbuse,
                includeLabels: includeLabels,
                includePermissionsForView: includePermissionsForView,
                supportsAllDrives: supportsAllDrives,
                supportsTeamDrives: supportsTeamDrives
            ),
            GoogleDriveContracts.API.Files.Download.Request.MediaHeaders(range: range)
        )
    }
}
