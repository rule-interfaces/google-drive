import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelList: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var labels: [Google.Drive.Label]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(kind: String? = nil, labels: [Google.Drive.Label]? = nil, nextPageToken: String? = nil) {
            self.kind = kind
            self.labels = labels
            self.nextPageToken = nextPageToken
        }
    }
}
