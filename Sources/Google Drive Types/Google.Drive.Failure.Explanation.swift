public import JSON
public import JSON_Macros
public import Product_Macro

extension Google.Drive.Failure {
    @Coded(nulls: .omitted)
    @Memberwise
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var code: Int32?
        public var message: String?
        public var status: String?
        public var errors: [Cause]?
        public var details: [JSON]?
    }
}
