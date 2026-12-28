import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct App: Hashable, Sendable, JSON.Coded {
        public var authorized: Bool?
        @Named("createInFolderTemplate")
        public var createInFolderTemplate: String?
        @Named("createUrl")
        public var createUrl: String?
        @Named("hasDriveWideScope")
        public var hasDriveWideScope: Bool?
        public var icons: [Google.Drive.AppIcons]?
        public var id: String?
        public var installed: Bool?
        public var kind: String?
        @Named("longDescription")
        public var longDescription: String?
        public var name: String?
        @Named("objectType")
        public var objectType: String?
        @Named("openUrlTemplate")
        public var openUrlTemplate: String?
        @Named("primaryFileExtensions")
        public var primaryFileExtensions: [String]?
        @Named("primaryMimeTypes")
        public var primaryMimeTypes: [String]?
        @Named("productId")
        public var productId: String?
        @Named("productUrl")
        public var productUrl: String?
        @Named("secondaryFileExtensions")
        public var secondaryFileExtensions: [String]?
        @Named("secondaryMimeTypes")
        public var secondaryMimeTypes: [String]?
        @Named("shortDescription")
        public var shortDescription: String?
        @Named("supportsCreate")
        public var supportsCreate: Bool?
        @Named("supportsImport")
        public var supportsImport: Bool?
        @Named("supportsMultiOpen")
        public var supportsMultiOpen: Bool?
        @Named("supportsOfflineCreate")
        public var supportsOfflineCreate: Bool?
        @Named("useByDefault")
        public var useByDefault: Bool?

        public init(
            authorized: Bool? = nil,
            createInFolderTemplate: String? = nil,
            createUrl: String? = nil,
            hasDriveWideScope: Bool? = nil,
            icons: [Google.Drive.AppIcons]? = nil,
            id: String? = nil,
            installed: Bool? = nil,
            kind: String? = nil,
            longDescription: String? = nil,
            name: String? = nil,
            objectType: String? = nil,
            openUrlTemplate: String? = nil,
            primaryFileExtensions: [String]? = nil,
            primaryMimeTypes: [String]? = nil,
            productId: String? = nil,
            productUrl: String? = nil,
            secondaryFileExtensions: [String]? = nil,
            secondaryMimeTypes: [String]? = nil,
            shortDescription: String? = nil,
            supportsCreate: Bool? = nil,
            supportsImport: Bool? = nil,
            supportsMultiOpen: Bool? = nil,
            supportsOfflineCreate: Bool? = nil,
            useByDefault: Bool? = nil
        ) {
            self.authorized = authorized
            self.createInFolderTemplate = createInFolderTemplate
            self.createUrl = createUrl
            self.hasDriveWideScope = hasDriveWideScope
            self.icons = icons
            self.id = id
            self.installed = installed
            self.kind = kind
            self.longDescription = longDescription
            self.name = name
            self.objectType = objectType
            self.openUrlTemplate = openUrlTemplate
            self.primaryFileExtensions = primaryFileExtensions
            self.primaryMimeTypes = primaryMimeTypes
            self.productId = productId
            self.productUrl = productUrl
            self.secondaryFileExtensions = secondaryFileExtensions
            self.secondaryMimeTypes = secondaryMimeTypes
            self.shortDescription = shortDescription
            self.supportsCreate = supportsCreate
            self.supportsImport = supportsImport
            self.supportsMultiOpen = supportsMultiOpen
            self.supportsOfflineCreate = supportsOfflineCreate
            self.useByDefault = useByDefault
        }
    }
}
