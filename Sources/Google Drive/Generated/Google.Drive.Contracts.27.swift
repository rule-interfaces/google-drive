public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleDriveContracts.API.Resumable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var create: GoogleDriveContracts.API.Resumable.Files.Create { get }
            var update: GoogleDriveContracts.API.Resumable.Files.Update { get }
        }
    }
}

extension GoogleDriveContracts.API.Resumable.Files: HTTP.Interface {}
