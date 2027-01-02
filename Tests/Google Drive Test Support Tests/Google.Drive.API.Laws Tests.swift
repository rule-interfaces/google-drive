import Google_Drive
import Google_Drive_Test_Support
import IETF_RFC_3986
import Testing

@Suite struct `Google.Drive.API.Laws Tests` {}

extension `Google.Drive.API.Laws Tests` {
    static let calls: [(call: Google.Drive.API.Call, method: HTTP.Method, target: String)] = [
        (.about(.get(.init())), .get, "/drive/v3/about"),
        (.files(.list(.init(.init(pageSize: 2)))), .get, "/drive/v3/files?pageSize=2"),
        (.files(.delete(.init(fileId: "f", .init()))), .delete, "/drive/v3/files/f"),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Google.Drive.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Google.Drive.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Google.Drive.API.Laws.reads(call))
    }

    @Test
    func `each nested interface reads back a call through its own router`() throws {
        #expect(try Google.Drive.API.About.Laws.reads(.get(.init(.init()))))
        #expect(try Google.Drive.API.Apps.Laws.reads(.list(.init(.init()))))
        #expect(try Google.Drive.API.Changes.Laws.reads(.list(.init(.init(pageToken: "x")))))
        #expect(try Google.Drive.API.Changes.StartPageToken.Laws.reads(.get(.init(.init()))))
        #expect(try Google.Drive.API.Changes.Watch.Laws.reads(.create(.init(.init(pageToken: "x"), .init()))))
        #expect(try Google.Drive.API.Channels.Laws.reads(.stop(.create(.init(.init())))))
        #expect(try Google.Drive.API.Channels.Stop.Laws.reads(.create(.init(.init()))))
        #expect(try Google.Drive.API.Drives.Laws.reads(.list(.init(.init()))))
        #expect(try Google.Drive.API.Files.Laws.reads(.list(.init(.init()))))
        #expect(try Google.Drive.API.Files.Accessproposals.Laws.reads(.list(.init(fileId: "x", .init()))))
        #expect(try Google.Drive.API.Files.Approvals.Laws.reads(.list(.init(fileId: "x", .init()))))
        #expect(try Google.Drive.API.Files.Comments.Laws.reads(.list(.init(fileId: "x", .init()))))
        #expect(try Google.Drive.API.Files.Comments.Replies.Laws.reads(.list(.init(fileId: "x", commentId: "x", .init()))))
        #expect(try Google.Drive.API.Files.Download.Laws.reads(.media(.init(fileId: "x", .init(), .init()))))
        #expect(try Google.Drive.API.Files.Export.Laws.reads(.get(.init(fileId: "x", .init(mimeType: "text/plain")))))
        #expect(try Google.Drive.API.Files.GenerateCseToken.Laws.reads(.get(.init(.init()))))
        #expect(try Google.Drive.API.Files.GenerateIds.Laws.reads(.get(.init(.init()))))
        #expect(try Google.Drive.API.Files.ListLabels.Laws.reads(.get(.init(fileId: "x", .init()))))
        #expect(try Google.Drive.API.Files.Permissions.Laws.reads(.list(.init(fileId: "x", .init()))))
        #expect(try Google.Drive.API.Files.Resumable.Laws.reads(.create(.init(.init(), .init(), .init()))))
        #expect(try Google.Drive.API.Files.Revisions.Laws.reads(.delete(.init(fileId: "x", revisionId: "x"))))
        #expect(try Google.Drive.API.Files.Revisions.Download.Laws.reads(.media(.init(fileId: "x", revisionId: "x", .init(), .init()))))
        #expect(try Google.Drive.API.Files.Trash.Laws.reads(.empty(.init(.init()))))
        #expect(try Google.Drive.API.Files.Upload.Laws.reads(.create(.init(.init(), .init([])))))
        #expect(try Google.Drive.API.Operations.Laws.reads(.get(.init(name: "x", .init()))))
        #expect(try Google.Drive.API.Resumable.Laws.reads(.files(.create(.send(.init(url: .init(unchecked: "https://example.com/upload"), .init(), .init([])))))))
        #expect(try Google.Drive.API.Resumable.Files.Laws.reads(.create(.send(.init(url: .init(unchecked: "https://example.com/upload"), .init(), .init([]))))))
        #expect(try Google.Drive.API.Resumable.Files.Create.Laws.reads(.send(.init(url: .init(unchecked: "https://example.com/upload"), .init(), .init([])))))
        #expect(try Google.Drive.API.Resumable.Files.Update.Laws.reads(.send(.init(url: .init(unchecked: "https://example.com/upload"), .init(), .init([])))))
        #expect(try Google.Drive.API.Teamdrives.Laws.reads(.list(.init(.init()))))
    }
}
