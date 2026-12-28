public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revision: Hashable, Sendable, JSON.Coded {
        @Named("exportLinks")
        public var exportLinks: [String: String]?
        public var id: String?
        @Named("keepForever")
        public var keepForever: Bool?
        public var kind: String?
        @Named("lastModifyingUser")
        public var lastModifyingUser: Google.Drive.User?
        @Named("md5Checksum")
        public var md5Checksum: String?
        @Named("mimeType")
        public var mimeType: String?
        @Named("modifiedTime")
        public var modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("originalFilename")
        public var originalFilename: String?
        @Named("publishAuto")
        public var publishAuto: Bool?
        public var published: Bool?
        @Named("publishedLink")
        public var publishedLink: String?
        @Named("publishedOutsideDomain")
        public var publishedOutsideDomain: Bool?
        public var size: Coder::Coder.Text<Int64>?

        public init(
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
        ) {
            self.exportLinks = exportLinks
            self.id = id
            self.keepForever = keepForever
            self.kind = kind
            self.lastModifyingUser = lastModifyingUser
            self.md5Checksum = md5Checksum
            self.mimeType = mimeType
            self.modifiedTime = modifiedTime
            self.originalFilename = originalFilename
            self.publishAuto = publishAuto
            self.published = published
            self.publishedLink = publishedLink
            self.publishedOutsideDomain = publishedOutsideDomain
            self.size = size
        }
    }
}
