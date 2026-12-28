public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentRestriction: Hashable, Sendable, JSON.Coded {
        @Named("ownerRestricted")
        public var ownerRestricted: Bool?
        @Named("readOnly")
        public var readOnly: Bool?
        public var reason: String?
        @Named("restrictingUser")
        public var restrictingUser: Google.Drive.User?
        @Named("restrictionTime")
        public var restrictionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("systemRestricted")
        public var systemRestricted: Bool?
        public var type: String?

        public init(
            ownerRestricted: Bool? = nil,
            readOnly: Bool? = nil,
            reason: String? = nil,
            restrictingUser: Google.Drive.User? = nil,
            restrictionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            systemRestricted: Bool? = nil,
            type: String? = nil
        ) {
            self.ownerRestricted = ownerRestricted
            self.readOnly = readOnly
            self.reason = reason
            self.restrictingUser = restrictingUser
            self.restrictionTime = restrictionTime
            self.systemRestricted = systemRestricted
            self.type = type
        }
    }
}
