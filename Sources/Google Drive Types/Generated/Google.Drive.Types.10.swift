import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceReviewer: Hashable, Sendable, JSON.Coded {
        @Named("addedReviewerEmail")
        public var addedReviewerEmail: String?
        @Named("removedReviewerEmail")
        public var removedReviewerEmail: String?

        public init(addedReviewerEmail: String? = nil, removedReviewerEmail: String? = nil) {
            self.addedReviewerEmail = addedReviewerEmail
            self.removedReviewerEmail = removedReviewerEmail
        }
    }
}
