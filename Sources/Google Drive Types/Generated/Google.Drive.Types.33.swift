import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeList: Hashable, Sendable, JSON.Coded {
        public var changes: [Google.Drive.Change]?
        public var kind: String?
        @Named("newStartPageToken")
        public var newStartPageToken: String?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(changes: [Google.Drive.Change]? = nil, kind: String? = nil, newStartPageToken: String? = nil, nextPageToken: String? = nil) {
            self.changes = changes
            self.kind = kind
            self.newStartPageToken = newStartPageToken
            self.nextPageToken = nextPageToken
        }
    }
}
