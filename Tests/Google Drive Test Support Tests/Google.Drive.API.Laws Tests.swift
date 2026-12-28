import Google_Drive
import Google_Drive_Test_Support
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
}
