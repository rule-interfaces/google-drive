public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeneratedIds: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?
        public var kind: String?
        public var space: String?

        public init(ids: [String]? = nil, kind: String? = nil, space: String? = nil) {
            self.ids = ids
            self.kind = kind
            self.space = space
        }
    }
}
