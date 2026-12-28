import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAccessProposalsResponse: Hashable, Sendable, JSON.Coded {
        @Named("accessProposals")
        public var accessProposals: [Google.Drive.AccessProposal]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(accessProposals: [Google.Drive.AccessProposal]? = nil, nextPageToken: String? = nil) {
            self.accessProposals = accessProposals
            self.nextPageToken = nextPageToken
        }
    }
}
