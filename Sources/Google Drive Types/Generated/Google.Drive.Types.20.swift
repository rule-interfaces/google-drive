public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateCseTokenResponse: Hashable, Sendable, JSON.Coded {
        @Named("currentKaclsId")
        public var currentKaclsId: Coder::Coder.Text<Int64>?
        @Named("currentKaclsName")
        public var currentKaclsName: String?
        @Named("fileId")
        public var fileId: String?
        public var jwt: String?
        public var kind: String?

        public init(currentKaclsId: Coder::Coder.Text<Int64>? = nil, currentKaclsName: String? = nil, fileId: String? = nil, jwt: String? = nil, kind: String? = nil) {
            self.currentKaclsId = currentKaclsId
            self.currentKaclsName = currentKaclsName
            self.fileId = fileId
            self.jwt = jwt
            self.kind = kind
        }
    }
}
