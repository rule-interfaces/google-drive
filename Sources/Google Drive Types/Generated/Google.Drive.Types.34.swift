import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DriveList: Hashable, Sendable, JSON.Coded {
        public var drives: [Google.Drive.Drive]?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(drives: [Google.Drive.Drive]? = nil, kind: String? = nil, nextPageToken: String? = nil) {
            self.drives = drives
            self.kind = kind
            self.nextPageToken = nextPageToken
        }
    }
}
