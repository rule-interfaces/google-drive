import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppIcons: Hashable, Sendable, JSON.Coded {
        public var category: String?
        @Named("iconUrl")
        public var iconUrl: String?
        public var size: Int32?

        public init(category: String? = nil, iconUrl: String? = nil, size: Int32? = nil) {
            self.category = category
            self.iconUrl = iconUrl
            self.size = size
        }
    }
}
