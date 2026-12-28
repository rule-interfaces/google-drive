import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddReviewer: Hashable, Sendable, JSON.Coded {
        @Named("addedReviewerEmail")
        public var addedReviewerEmail: String?

        public init(addedReviewerEmail: String? = nil) {
            self.addedReviewerEmail = addedReviewerEmail
        }
    }
}
