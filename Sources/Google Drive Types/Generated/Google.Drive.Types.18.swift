import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Label: Hashable, Sendable, JSON.Coded {
        public var fields: [String: Google.Drive.LabelField]?
        public var id: String?
        public var kind: String?
        @Named("revisionId")
        public var revisionId: String?

        public init(fields: [String: Google.Drive.LabelField]? = nil, id: String? = nil, kind: String? = nil, revisionId: String? = nil) {
            self.fields = fields
            self.id = id
            self.kind = kind
            self.revisionId = revisionId
        }
    }
}
