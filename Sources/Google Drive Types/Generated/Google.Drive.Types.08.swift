import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApprovalList: Hashable, Sendable, JSON.Coded {
        public var items: [Google.Drive.Approval]?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(items: [Google.Drive.Approval]? = nil, kind: String? = nil, nextPageToken: String? = nil) {
            self.items = items
            self.kind = kind
            self.nextPageToken = nextPageToken
        }
    }
}
