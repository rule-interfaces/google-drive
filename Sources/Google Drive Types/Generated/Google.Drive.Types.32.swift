import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartPageToken: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        @Named("startPageToken")
        public var startPageToken: String?

        public init(kind: String? = nil, startPageToken: String? = nil) {
            self.kind = kind
            self.startPageToken = startPageToken
        }
    }
}
