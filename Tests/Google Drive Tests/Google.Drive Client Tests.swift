#if HTTPClient
    import Byte
    import Google_Drive
    import Google_Drive_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Google.Drive Client Tests` {}

    extension `Google.Drive Client Tests` {
        final class Record: Sendable {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
        }

        static func drive(
            answering record: Record,
            _ answer: @escaping @Sendable (HTTP.Router.Request) -> HTTP.Router.Response
        ) throws -> Google.Drive.Path {
            let network = HTTP.Client.answered { request in
                record.asked.withLock { $0.append(request) }
                return answer(request)
            }
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            return Google.Drive.Path(Google.Drive.API(over: try Google.Drive.client(access: access, over: network)))
        }

        static func bytes(_ text: String) -> [Byte] { text.utf8.map(Byte.init(bitPattern:)) }

        static func text(_ request: HTTP.Router.Request) -> String {
            String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
        }

        @Test
        func `an upload with its metadata is one request with the file's JSON and its bytes`() async throws {
            let record = Record()
            let drive = try Self.drive(answering: record) { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: Self.bytes(#"{"id":"1","name":"a.txt","mimeType":"text/plain"}"#))
            }
            let file = try await drive.files.upload.multipart(
                .init(fields: "id,name"),
                .init(
                    root: .init(name: "a.txt"),
                    media: .init(type: try HTTP.MediaType("text/plain"), content: Self.bytes("Hello"))
                )
            )
            #expect(file.id == "1")
            #expect(file.name == "a.txt")
            let request = try #require(record.asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://www.googleapis.com/upload/drive/v3/files?uploadType=multipart&fields=id,name")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            let type = try #require(request.headers[.contentType].first?.text)
            #expect(type.hasPrefix("multipart/related; boundary="))
            let boundary = String(type.dropFirst("multipart/related; boundary=".count))
            #expect(
                Self.text(request)
                    == "--\(boundary)\r\nContent-Type: application/json\r\n\r\n{\"name\":\"a.txt\"}\r\n"
                    + "--\(boundary)\r\nContent-Type: text/plain\r\n\r\nHello\r\n--\(boundary)--\r\n"
            )
        }

        @Test
        func `a download asks for the bytes of a file, whole or a range of them`() async throws {
            let record = Record()
            let drive = try Self.drive(answering: record) { _ in
                HTTP.Router.Response(status: .partialContent, headers: [], content: Self.bytes("Hell"))
            }
            let bytes = try await drive.file("1").download.media(.init(), .init(range: "bytes=0-3"))
            #expect(bytes == Self.bytes("Hell"))
            let request = try #require(record.asked.withLock { $0.first })
            #expect(request.method == .get)
            #expect(request.target.reference == "https://www.googleapis.com/drive/v3/files/1?alt=media")
            #expect(request.headers[.range].map(\.text) == ["bytes=0-3"])
        }

        @Test
        func `an export asks for a Google document in another media type and gives its bytes`() async throws {
            let record = Record()
            let drive = try Self.drive(answering: record) { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: Self.bytes("a,b"))
            }
            let bytes = try await drive.file("1").export.get(mimeType: "text/csv")
            #expect(bytes == Self.bytes("a,b"))
            let request = try #require(record.asked.withLock { $0.first })
            #expect(request.method == .get)
            #expect(request.target.reference == "https://www.googleapis.com/drive/v3/files/1/export?mimeType=text/csv")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
        }

        @Test
        func `a file is updated with one request that sends only what changes`() async throws {
            let record = Record()
            let drive = try Self.drive(answering: record) { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: Self.bytes(#"{"id":"1","name":"b.txt"}"#))
            }
            let file = try await drive.file("1").update(.init(addParents: "2"), .init(name: "b.txt"))
            #expect(file.name == "b.txt")
            let request = try #require(record.asked.withLock { $0.first })
            #expect(request.method == .patch)
            #expect(request.target.reference == "https://www.googleapis.com/drive/v3/files/1?addParents=2")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Self.text(request) == #"{"name":"b.txt"}"#)
        }
    }
#endif
