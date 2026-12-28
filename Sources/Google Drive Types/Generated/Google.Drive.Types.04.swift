import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevisionList: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var revisions: [Google.Drive.Revision]?

        public init(kind: String? = nil, nextPageToken: String? = nil, revisions: [Google.Drive.Revision]? = nil) {
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.revisions = revisions
        }
    }
}
