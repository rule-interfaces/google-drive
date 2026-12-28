import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppList: Hashable, Sendable, JSON.Coded {
        @Named("defaultAppIds")
        public var defaultAppIds: [String]?
        public var items: [Google.Drive.App]?
        public var kind: String?
        @Named("selfLink")
        public var selfLink: String?

        public init(defaultAppIds: [String]? = nil, items: [Google.Drive.App]? = nil, kind: String? = nil, selfLink: String? = nil) {
            self.defaultAppIds = defaultAppIds
            self.items = items
            self.kind = kind
            self.selfLink = selfLink
        }
    }
}
