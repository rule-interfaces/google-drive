public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecryptionMetadata: Hashable, Sendable, JSON.Coded {
        @Named("aes256GcmChunkSize")
        public var aes256GcmChunkSize: String?
        @Named("encryptionResourceKeyHash")
        public var encryptionResourceKeyHash: String?
        public var jwt: String?
        @Named("kaclsId")
        public var kaclsId: Coder::Coder.Text<Int64>?
        @Named("kaclsName")
        public var kaclsName: String?
        @Named("keyFormat")
        public var keyFormat: String?
        @Named("wrappedKey")
        public var wrappedKey: String?

        public init(
            aes256GcmChunkSize: String? = nil,
            encryptionResourceKeyHash: String? = nil,
            jwt: String? = nil,
            kaclsId: Coder::Coder.Text<Int64>? = nil,
            kaclsName: String? = nil,
            keyFormat: String? = nil,
            wrappedKey: String? = nil
        ) {
            self.aes256GcmChunkSize = aes256GcmChunkSize
            self.encryptionResourceKeyHash = encryptionResourceKeyHash
            self.jwt = jwt
            self.kaclsId = kaclsId
            self.kaclsName = kaclsName
            self.keyFormat = keyFormat
            self.wrappedKey = wrappedKey
        }
    }
}
