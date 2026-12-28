public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelField: Hashable, Sendable, JSON.Coded {
        @Named("dateString")
        public var dateString: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]?
        public var id: String?
        public var integer: [Coder::Coder.Text<Int64>]?
        public var kind: String?
        public var selection: [String]?
        public var text: [String]?
        public var user: [Google.Drive.User]?
        @Named("valueType")
        public var valueType: String?

        public init(
            dateString: [Coder::Coder.Text<IETF.RFC.`3339`.FullDate>]? = nil,
            id: String? = nil,
            integer: [Coder::Coder.Text<Int64>]? = nil,
            kind: String? = nil,
            selection: [String]? = nil,
            text: [String]? = nil,
            user: [Google.Drive.User]? = nil,
            valueType: String? = nil
        ) {
            self.dateString = dateString
            self.id = id
            self.integer = integer
            self.kind = kind
            self.selection = selection
            self.text = text
            self.user = user
            self.valueType = valueType
        }
    }
}
