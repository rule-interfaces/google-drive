public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessProposalRoleAndView: Hashable, Sendable, JSON.Coded {
        public var role: String?
        public var view: String?

        public init(role: String? = nil, view: String? = nil) {
            self.role = role
            self.view = view
        }
    }
}
