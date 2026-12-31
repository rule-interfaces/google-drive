public import Coder
public import Google_Drive_Types
public import IETF_RFC_3339

extension Google.Drive.Path.File {
    public struct Revision: Sendable {
        package let contract: GoogleDriveContracts.API
        package let fileId: String
        package let revisionId: String
    }
}

extension Google.Drive.Path.File {
    public func revision(_ revisionId: String) -> Google.Drive.Path.File.Revision { .init(contract: contract, fileId: fileId, revisionId: revisionId) }
}

extension Google.Drive.Path.File.Revision {
    public func get(acknowledgeAbuse: Bool? = nil, fields: String? = nil) async throws(Google.Drive.Failure) -> Google.Drive.Revision {
        try await self.contract.files.revisions.get(
            fileId: self.fileId,
            revisionId: self.revisionId,
            GoogleDriveContracts.API.Files.Revisions.Request.GetQuery(acknowledgeAbuse: acknowledgeAbuse, fields: fields)
        )
    }

    public func update(
        fields: String? = nil,
        exportLinks: [String: String]? = nil,
        id: String? = nil,
        keepForever: Bool? = nil,
        kind: String? = nil,
        lastModifyingUser: Google.Drive.User? = nil,
        md5Checksum: String? = nil,
        mimeType: String? = nil,
        modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        originalFilename: String? = nil,
        publishAuto: Bool? = nil,
        published: Bool? = nil,
        publishedLink: String? = nil,
        publishedOutsideDomain: Bool? = nil,
        size: Coder::Coder.Text<Int64>? = nil
    ) async throws(Google.Drive.Failure) -> Google.Drive.Revision {
        try await self.contract.files.revisions.update(
            fileId: self.fileId,
            revisionId: self.revisionId,
            GoogleDriveContracts.API.Files.Revisions.Request.UpdateQuery(fields: fields),
            GoogleDriveContracts.API.Files.Revisions.Request.Update(
                exportLinks: exportLinks,
                id: id,
                keepForever: keepForever,
                kind: kind,
                lastModifyingUser: lastModifyingUser,
                md5Checksum: md5Checksum,
                mimeType: mimeType,
                modifiedTime: modifiedTime,
                originalFilename: originalFilename,
                publishAuto: publishAuto,
                published: published,
                publishedLink: publishedLink,
                publishedOutsideDomain: publishedOutsideDomain,
                size: size
            )
        )
    }

    public func delete() async throws(Google.Drive.Failure) { try await self.contract.files.revisions.delete(fileId: self.fileId, revisionId: self.revisionId) }
}
