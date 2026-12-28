public import JSON
public import JSON_Macros

extension Google.Drive.Failure.Explanation {
    @Coded(nulls: .omitted)
    @frozen public struct Cause: JSON.Coded, Hashable, Sendable {
        public var reason: String?
        public var message: String?
        public var location: String?

        public init(reason: String? = nil, message: String? = nil, location: String? = nil) {
            self.reason = reason
            self.message = message
            self.location = location
        }
    }
}
