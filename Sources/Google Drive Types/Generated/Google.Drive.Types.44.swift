public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelFieldModification: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String?
        public var kind: String?
        @Named("setDateValues")
        public var setDateValues: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]?
        @Named("setIntegerValues")
        public var setIntegerValues: [Coder::Coder.Text<Int64>]?
        @Named("setSelectionValues")
        public var setSelectionValues: [String]?
        @Named("setTextValues")
        public var setTextValues: [String]?
        @Named("setUserValues")
        public var setUserValues: [String]?
        @Named("unsetValues")
        public var unsetValues: Bool?

        public init(
            fieldId: String? = nil,
            kind: String? = nil,
            setDateValues: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]? = nil,
            setIntegerValues: [Coder::Coder.Text<Int64>]? = nil,
            setSelectionValues: [String]? = nil,
            setTextValues: [String]? = nil,
            setUserValues: [String]? = nil,
            unsetValues: Bool? = nil
        ) {
            self.fieldId = fieldId
            self.kind = kind
            self.setDateValues = setDateValues
            self.setIntegerValues = setIntegerValues
            self.setSelectionValues = setSelectionValues
            self.setTextValues = setTextValues
            self.setUserValues = setUserValues
            self.unsetValues = unsetValues
        }
    }
}
