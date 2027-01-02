import Byte
import Google_Drive
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Google.Drive.Failure.Refusal Tests` {}

extension `Google.Drive.Failure.Refusal Tests` {
    static func answering(_ status: HTTP.Status, _ body: String) -> Google.Drive.Path {
        Google.Drive.Path(
            Google.Drive.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: [Byte](utf8: body))
            })
        )
    }

    @Test
    func `a refusal keeps Google's code, words and reasons`() async {
        let drive = Self.answering(
            .notFound,
            """
            {"error": {"code": 404, "message": "File not found: 1.",
                       "errors": [{"domain": "global", "reason": "notFound", "message": "File not found: 1.", "location": "fileId"}]}}
            """
        )
        await #expect {
            _ = try await drive.file("1").get()
        } throws: { error in
            guard case Google.Drive.Failure.refused(.notFound, let explanation?) = error else { return false }
            return explanation.code == 404 && explanation.errors?.first?.reason == "notFound" && explanation.errors?.first?.location == "fileId"
        }
    }

    @Test
    func `a refusal that is no JSON keeps its status`() async {
        await #expect(throws: Google.Drive.Failure.refused(.badGateway, nil)) {
            try await Self.answering(.badGateway, "<html>").file("1").delete()
        }
    }

    @Test
    func `a refusal is written as Google writes it and read back`() throws {
        let refusal = Google.Drive.Failure.Refusal()
        let failure = Google.Drive.Failure.refused(.conflict, .init(code: 409, message: "Exists."))
        var response = HTTP.Router.Response(status: .ok, headers: [], content: nil)
        try refusal.serialize(failure, into: &response)
        #expect(response.status == .conflict)
        #expect(try refusal.parse(&response) == failure)
    }
}

extension `Google.Drive.Failure.Refusal Tests` {

    @Test
    func `a refusal inside a list keeps Google's explanation`() throws {
        var response = HTTP.Router.Response(
            status: .badRequest,
            headers: [],
            content: [Byte](utf8: #"[{"error": {"code": 400, "message": "Bad query.", "status": "INVALID_ARGUMENT"}}]"#)
        )
        let failure = try Google.Drive.Failure.Refusal().parse(&response)
        #expect(failure == .refused(.badRequest, .init(code: 400, message: "Bad query.", status: "INVALID_ARGUMENT")))
    }
}
