public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Drive {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Change: Hashable, Sendable, JSON.Coded {
        @Named("changeType")
        public var changeType: String?
        public var drive: Google.Drive.Drive?
        @Named("driveId")
        public var driveId: String?
        public var file: Google.Drive.File?
        @Named("fileId")
        public var fileId: String?
        public var kind: String?
        public var removed: Bool?
        @Named("teamDrive")
        public var teamDrive: Google.Drive.TeamDrive?
        @Named("teamDriveId")
        public var teamDriveId: String?
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: String?

        @inline(never)
        public init(
            changeType: String? = nil,
            drive: Google.Drive.Drive? = nil,
            driveId: String? = nil,
            file: Google.Drive.File? = nil,
            fileId: String? = nil,
            kind: String? = nil,
            removed: Bool? = nil,
            teamDrive: Google.Drive.TeamDrive? = nil,
            teamDriveId: String? = nil,
            time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            type: String? = nil
        ) {
            self.changeType = changeType
            self.drive = drive
            self.driveId = driveId
            self.file = file
            self.fileId = fileId
            self.kind = kind
            self.removed = removed
            self.teamDrive = teamDrive
            self.teamDriveId = teamDriveId
            self.time = time
            self.type = type
        }
    }
}
