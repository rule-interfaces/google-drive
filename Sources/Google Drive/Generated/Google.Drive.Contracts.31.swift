public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleDriveContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var files: GoogleDriveContracts.API.Files { get }
            var about: GoogleDriveContracts.API.About { get }
            var apps: GoogleDriveContracts.API.Apps { get }
            var changes: GoogleDriveContracts.API.Changes { get }
            var channels: GoogleDriveContracts.API.Channels { get }
            var drives: GoogleDriveContracts.API.Drives { get }
            var resumable: GoogleDriveContracts.API.Resumable { get }
            var operations: GoogleDriveContracts.API.Operations { get }
            var teamdrives: GoogleDriveContracts.API.Teamdrives { get }
        }
    }
}

extension GoogleDriveContracts.API: HTTP.Interface {}
