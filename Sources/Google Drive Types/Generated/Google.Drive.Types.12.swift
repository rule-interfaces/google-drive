public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reply: Hashable, Sendable, JSON.Coded {
        public var action: String?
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

        public init(
            action: String? = nil,
            assigneeEmailAddress: String? = nil,
            author: Google.Drive.User? = nil,
            content: String? = nil,
            createdTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deleted: Bool? = nil,
            htmlContent: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            mentionedEmailAddresses: [String]? = nil,
            modifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.action = action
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
        }
    }
}
