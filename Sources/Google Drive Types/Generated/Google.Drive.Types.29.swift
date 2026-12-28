public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct About: Hashable, Sendable, JSON.Coded {
        @Named("appInstalled")
        public var appInstalled: Bool?
        @Named("canCreateDrives")
        public var canCreateDrives: Bool?
        @Named("canCreateTeamDrives")
        public var canCreateTeamDrives: Bool?
        @Named("driveThemes")
        public var driveThemes: [Google.Drive.About.DriveThemes]?
        @Named("exportFormats")
        public var exportFormats: [String: [String]]?
        @Named("folderColorPalette")
        public var folderColorPalette: [String]?
        @Named("importFormats")
        public var importFormats: [String: [String]]?
        public var kind: String?
        @Named("maxImportSizes")
        public var maxImportSizes: [String: Coder::Coder.Text<Int64>]?
        @Named("maxUploadSize")
        public var maxUploadSize: Coder::Coder.Text<Int64>?
        @Named("storageQuota")
        public var storageQuota: Google.Drive.About.StorageQuota?
        @Named("teamDriveThemes")
        public var teamDriveThemes: [Google.Drive.About.TeamDriveThemes]?
        public var user: Google.Drive.User?

        public init(
            appInstalled: Bool? = nil,
            canCreateDrives: Bool? = nil,
            canCreateTeamDrives: Bool? = nil,
            driveThemes: [Google.Drive.About.DriveThemes]? = nil,
            exportFormats: [String: [String]]? = nil,
            folderColorPalette: [String]? = nil,
            importFormats: [String: [String]]? = nil,
            kind: String? = nil,
            maxImportSizes: [String: Coder::Coder.Text<Int64>]? = nil,
            maxUploadSize: Coder::Coder.Text<Int64>? = nil,
            storageQuota: Google.Drive.About.StorageQuota? = nil,
            teamDriveThemes: [Google.Drive.About.TeamDriveThemes]? = nil,
            user: Google.Drive.User? = nil
        ) {
            self.appInstalled = appInstalled
            self.canCreateDrives = canCreateDrives
            self.canCreateTeamDrives = canCreateTeamDrives
            self.driveThemes = driveThemes
            self.exportFormats = exportFormats
            self.folderColorPalette = folderColorPalette
            self.importFormats = importFormats
            self.kind = kind
            self.maxImportSizes = maxImportSizes
            self.maxUploadSize = maxUploadSize
            self.storageQuota = storageQuota
            self.teamDriveThemes = teamDriveThemes
            self.user = user
        }
    }
}

extension Google.Drive.About {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DriveThemes: Hashable, Sendable, JSON.Coded {
        @Named("backgroundImageLink")
        public var backgroundImageLink: String?
        @Named("colorRgb")
        public var colorRgb: String?
        public var id: String?

        public init(backgroundImageLink: String? = nil, colorRgb: String? = nil, id: String? = nil) {
            self.backgroundImageLink = backgroundImageLink
            self.colorRgb = colorRgb
            self.id = id
        }
    }
}

extension Google.Drive.About {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageQuota: Hashable, Sendable, JSON.Coded {
        public var limit: Coder::Coder.Text<Int64>?
        public var usage: Coder::Coder.Text<Int64>?
        @Named("usageInDrive")
        public var usageInDrive: Coder::Coder.Text<Int64>?
        @Named("usageInDriveTrash")
        public var usageInDriveTrash: Coder::Coder.Text<Int64>?

        public init(limit: Coder::Coder.Text<Int64>? = nil, usage: Coder::Coder.Text<Int64>? = nil, usageInDrive: Coder::Coder.Text<Int64>? = nil, usageInDriveTrash: Coder::Coder.Text<Int64>? = nil) {
            self.limit = limit
            self.usage = usage
            self.usageInDrive = usageInDrive
            self.usageInDriveTrash = usageInDriveTrash
        }
    }
}

extension Google.Drive.About {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamDriveThemes: Hashable, Sendable, JSON.Coded {
        @Named("backgroundImageLink")
        public var backgroundImageLink: String?
        @Named("colorRgb")
        public var colorRgb: String?
        public var id: String?

        public init(backgroundImageLink: String? = nil, colorRgb: String? = nil, id: String? = nil) {
            self.backgroundImageLink = backgroundImageLink
            self.colorRgb = colorRgb
            self.id = id
        }
    }
}
