import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientEncryptionDetails: Hashable, Sendable, JSON.Coded {
        @Named("decryptionMetadata")
        public var decryptionMetadata: Google.Drive.DecryptionMetadata?
        @Named("encryptionState")
        public var encryptionState: String?

        public init(decryptionMetadata: Google.Drive.DecryptionMetadata? = nil, encryptionState: String? = nil) {
            self.decryptionMetadata = decryptionMetadata
            self.encryptionState = encryptionState
        }
    }
}
