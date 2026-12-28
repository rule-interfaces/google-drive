import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DownloadRestriction: Hashable, Sendable, JSON.Coded {
        @Named("restrictedForReaders")
        public var restrictedForReaders: Bool?
        @Named("restrictedForWriters")
        public var restrictedForWriters: Bool?

        public init(restrictedForReaders: Bool? = nil, restrictedForWriters: Bool? = nil) {
            self.restrictedForReaders = restrictedForReaders
            self.restrictedForWriters = restrictedForWriters
        }
    }
}
