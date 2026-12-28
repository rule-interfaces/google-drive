import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DownloadRestrictionsMetadata: Hashable, Sendable, JSON.Coded {
        @Named("effectiveDownloadRestrictionWithContext")
        public var effectiveDownloadRestrictionWithContext: Google.Drive.DownloadRestriction?
        @Named("itemDownloadRestriction")
        public var itemDownloadRestriction: Google.Drive.DownloadRestriction?

        public init(effectiveDownloadRestrictionWithContext: Google.Drive.DownloadRestriction? = nil, itemDownloadRestriction: Google.Drive.DownloadRestriction? = nil) {
            self.effectiveDownloadRestrictionWithContext = effectiveDownloadRestrictionWithContext
            self.itemDownloadRestriction = itemDownloadRestriction
        }
    }
}
