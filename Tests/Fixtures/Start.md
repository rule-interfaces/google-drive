Uploads, downloads and exports of a file, with the chain from `Google.Drive.Path(api)`:

- at once: `.files.upload.create(query, .init(bytes, as: type))`;
- at once with its metadata: `.files.upload.multipart(query, .init(root: .init(name: "a.txt"), media: .init(type: type, content: bytes)))`;
- resumable: `.files.resumable.createReply(query, headers, metadata)` gives the session's address in `headers.location`, and `.resumable.files.create.send(url:_:_:)` sends a part with `Content-Range`. The reply is the file once the upload is whole, and before that status 308 with the header `Range`;
- download: `.file(id).download.media(query, .init(range: "bytes=0-1023"))`;
- export of a Google document: `.file(id).export.get(mimeType: "text/csv")`.

Drive gives few properties unless `fields` names them, and `about.get` and the calls for comments refuse a request without it.

`swift run --traits Generator "Google Drive Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
