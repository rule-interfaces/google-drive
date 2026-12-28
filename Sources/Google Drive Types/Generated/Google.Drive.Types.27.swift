import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifyLabelsResponse: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        @Named("modifiedLabels")
        public var modifiedLabels: [Google.Drive.Label]?

        public init(kind: String? = nil, modifiedLabels: [Google.Drive.Label]? = nil) {
            self.kind = kind
            self.modifiedLabels = modifiedLabels
        }
    }
}
