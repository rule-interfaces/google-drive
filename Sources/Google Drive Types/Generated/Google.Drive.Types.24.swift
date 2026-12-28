import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileList: Hashable, Sendable, JSON.Coded {
        public var files: [Google.Drive.File]?
        @Named("incompleteSearch")
        public var incompleteSearch: Bool?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(files: [Google.Drive.File]? = nil, incompleteSearch: Bool? = nil, kind: String? = nil, nextPageToken: String? = nil) {
            self.files = files
            self.incompleteSearch = incompleteSearch
            self.kind = kind
            self.nextPageToken = nextPageToken
        }
    }
}
