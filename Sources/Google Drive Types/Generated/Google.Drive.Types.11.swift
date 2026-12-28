import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplyList: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var replies: [Google.Drive.Reply]?

        public init(kind: String? = nil, nextPageToken: String? = nil, replies: [Google.Drive.Reply]? = nil) {
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.replies = replies
        }
    }
}
