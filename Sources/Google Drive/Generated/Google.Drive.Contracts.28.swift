public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleDriveContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resumable: Resumable.Interface, Sendable {
        public protocol Interface {
            var files: GoogleDriveContracts.API.Resumable.Files { get }
        }
    }
}

extension GoogleDriveContracts.API.Resumable: HTTP.Interface {}
