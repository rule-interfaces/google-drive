import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamDriveList: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("teamDrives")
        public var teamDrives: [Google.Drive.TeamDrive]?

        public init(kind: String? = nil, nextPageToken: String? = nil, teamDrives: [Google.Drive.TeamDrive]? = nil) {
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.teamDrives = teamDrives
        }
    }
}
