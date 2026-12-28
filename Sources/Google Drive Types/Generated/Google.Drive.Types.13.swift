import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommentList: Hashable, Sendable, JSON.Coded {
        public var comments: [Google.Drive.Comment]?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(comments: [Google.Drive.Comment]? = nil, kind: String? = nil, nextPageToken: String? = nil) {
            self.comments = comments
            self.kind = kind
            self.nextPageToken = nextPageToken
        }
    }
}
