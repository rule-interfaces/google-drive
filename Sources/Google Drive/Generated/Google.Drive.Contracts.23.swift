public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleDriveContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            var stop: GoogleDriveContracts.API.Channels.Stop { get }
        }
    }
}

extension GoogleDriveContracts.API.Channels: HTTP.Interface {}
