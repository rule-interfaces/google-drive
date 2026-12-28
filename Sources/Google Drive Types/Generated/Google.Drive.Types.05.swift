public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessProposal: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("fileId")
        public var fileId: String?
        @Named("proposalId")
        public var proposalId: String?
        @Named("recipientEmailAddress")
        public var recipientEmailAddress: String?
        @Named("requestMessage")
        public var requestMessage: String?
        @Named("requesterEmailAddress")
        public var requesterEmailAddress: String?
        @Named("rolesAndViews")
        public var rolesAndViews: [Google.Drive.AccessProposalRoleAndView]?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fileId: String? = nil,
            proposalId: String? = nil,
            recipientEmailAddress: String? = nil,
            requestMessage: String? = nil,
            requesterEmailAddress: String? = nil,
            rolesAndViews: [Google.Drive.AccessProposalRoleAndView]? = nil
        ) {
            self.createTime = createTime
            self.fileId = fileId
            self.proposalId = proposalId
            self.recipientEmailAddress = recipientEmailAddress
            self.requestMessage = requestMessage
            self.requesterEmailAddress = requesterEmailAddress
            self.rolesAndViews = rolesAndViews
        }
    }
}
