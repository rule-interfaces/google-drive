import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelModification: Hashable, Sendable, JSON.Coded {
        @Named("fieldModifications")
        public var fieldModifications: [Google.Drive.LabelFieldModification]?
        public var kind: String?
        @Named("labelId")
        public var labelId: String?
        @Named("removeLabel")
        public var removeLabel: Bool?

        public init(fieldModifications: [Google.Drive.LabelFieldModification]? = nil, kind: String? = nil, labelId: String? = nil, removeLabel: Bool? = nil) {
            self.fieldModifications = fieldModifications
            self.kind = kind
            self.labelId = labelId
            self.removeLabel = removeLabel
        }
    }
}
