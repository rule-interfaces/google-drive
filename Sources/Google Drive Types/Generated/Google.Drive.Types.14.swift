public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comment: Hashable, Sendable, JSON.Coded {
        public var anchor: String?
        @Named("assigneeEmailAddress")
        public var assigneeEmailAddress: String?
        public var author: Google.Drive.User?
        public var content: String?
        @Named("createdTime")
        public var createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deleted: Bool?
        @Named("htmlContent")
        public var htmlContent: String?
        public var id: String?
        public var kind: String?
        @Named("mentionedEmailAddresses")
        public var mentionedEmailAddresses: [String]?
        @Named("modifiedTime")
        public var modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("quotedFileContent")
        public var quotedFileContent: Google.Drive.Comment.QuotedFileContent?
        public var replies: [Google.Drive.Reply]?
        public var resolved: Bool?

        public init(
            anchor: String? = nil,
            assigneeEmailAddress: String? = nil,
            author: Google.Drive.User? = nil,
            content: String? = nil,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deleted: Bool? = nil,
            htmlContent: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            mentionedEmailAddresses: [String]? = nil,
            modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            quotedFileContent: Google.Drive.Comment.QuotedFileContent? = nil,
            replies: [Google.Drive.Reply]? = nil,
            resolved: Bool? = nil
        ) {
            self.anchor = anchor
            self.assigneeEmailAddress = assigneeEmailAddress
            self.author = author
            self.content = content
            self.createdTime = createdTime
            self.deleted = deleted
            self.htmlContent = htmlContent
            self.id = id
            self.kind = kind
            self.mentionedEmailAddresses = mentionedEmailAddresses
            self.modifiedTime = modifiedTime
            self.quotedFileContent = quotedFileContent
            self.replies = replies
            self.resolved = resolved
        }
    }
}

extension Google.Drive.Comment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotedFileContent: Hashable, Sendable, JSON.Coded {
        @Named("mimeType")
        public var mimeType: String?
        public var value: String?

        public init(mimeType: String? = nil, value: String? = nil) {
            self.mimeType = mimeType
            self.value = value
        }
    }
}
