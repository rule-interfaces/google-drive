public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReviewerResponse: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var response: Google.Drive.ReviewerResponse.Response?
        public var reviewer: Google.Drive.User?

        public init(kind: String? = nil, response: Google.Drive.ReviewerResponse.Response? = nil, reviewer: Google.Drive.User? = nil) {
            self.kind = kind
            self.response = response
            self.reviewer = reviewer
        }
    }
}

extension Google.Drive.ReviewerResponse.Response {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RESPONSE_UNSPECIFIED": .responseUnspecified
            case "NO_RESPONSE": .noResponse
            case "APPROVED": .approved
            case "DECLINED": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .responseUnspecified: "RESPONSE_UNSPECIFIED"
        case .noResponse: "NO_RESPONSE"
        case .approved: "APPROVED"
        case .declined: "DECLINED"
        case .other(let value): value
        }
    }
}

extension Google.Drive.ReviewerResponse {
    public enum Response: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case responseUnspecified
        case noResponse
        case approved
        case declined
        case other(String)
    }
}
