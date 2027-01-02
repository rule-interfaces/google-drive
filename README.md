# google-drive

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

The Google Drive API in Swift, generated from Google's discovery file

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-drive", branch: "main")`
- `.product(name: "Google Drive", package: "google-drive")`
- `.product(name: "Google Drive HTTP Client", package: "google-drive")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google Drive Test Support", package: "google-drive")`

## Start

Uploads, downloads and exports of a file, with the chain from `Google.Drive.Path(api)`:

- at once: `.files.upload.create(query, .init(bytes, as: type))`;
- at once with its metadata: `.files.upload.multipart(query, .init(root: .init(name: "a.txt"), media: .init(type: type, content: bytes)))`;
- resumable: `.files.resumable.createReply(query, headers, metadata)` gives the session's address in `headers.location`, and `.resumable.files.create.send(url:_:_:)` sends a part with `Content-Range`. The reply is the file once the upload is whole, and before that status 308 with the header `Range`;
- download: `.file(id).download.media(query, .init(range: "bytes=0-1023"))`;
- export of a Google document: `.file(id).export.get(mimeType: "text/csv")`.

Drive gives few properties unless `fields` names them, and `about.get` and the calls for comments refuse a request without it.

`swift run --traits Generator "Google Drive Generator" generate` writes the files again, and `coverage` in its place lists what is missing.

## Products

- `Google Drive` (library)
- `Google Drive HTTP Client` (library)
- `Google Drive Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `GoogleDriveContracts.API.About`

- `get(_:)`: `GET /drive/v3/about`

### `GoogleDriveContracts.API.Apps`

- `get(appId:_:)`: `GET /drive/v3/apps/{appId}`
- `list(_:)`: `GET /drive/v3/apps`

### `GoogleDriveContracts.API.Changes`

- `list(_:)`: `GET /drive/v3/changes`

### `GoogleDriveContracts.API.Changes.StartPageToken`

- `get(_:)`: `GET /drive/v3/changes/startPageToken`

### `GoogleDriveContracts.API.Changes.Watch`

- `create(_:_:)`: `POST /drive/v3/changes/watch`

### `GoogleDriveContracts.API.Channels.Stop`

- `create(_:)`: `POST /drive/v3/channels/stop`

### `GoogleDriveContracts.API.Drives`

- `list(_:)`: `GET /drive/v3/drives`
- `create(_:_:)`: `POST /drive/v3/drives`
- `get(driveId:_:)`: `GET /drive/v3/drives/{driveId}`
- `update(driveId:_:_:)`: `PATCH /drive/v3/drives/{driveId}`
- `delete(driveId:_:)`: `DELETE /drive/v3/drives/{driveId}`
- `hide(driveId:_:)`: `POST /drive/v3/drives/{driveId}/hide`
- `unhide(driveId:_:)`: `POST /drive/v3/drives/{driveId}/unhide`

### `GoogleDriveContracts.API.Files`

- `copy(fileId:_:_:)`: `POST /drive/v3/files/{fileId}/copy`
- `list(_:)`: `GET /drive/v3/files`
- `create(_:_:)`: `POST /drive/v3/files`
- `get(fileId:_:)`: `GET /drive/v3/files/{fileId}`
- `update(fileId:_:_:)`: `PATCH /drive/v3/files/{fileId}`
- `delete(fileId:_:)`: `DELETE /drive/v3/files/{fileId}`
- `downloadFileId(fileId:_:)`: `POST /drive/v3/files/{fileId}/download`
- `modifyLabels(fileId:_:_:)`: `POST /drive/v3/files/{fileId}/modifyLabels`
- `watch(fileId:_:_:)`: `POST /drive/v3/files/{fileId}/watch`

### `GoogleDriveContracts.API.Files.Accessproposals`

- `resolve(fileId:proposalId:_:)`: `POST /drive/v3/files/{fileId}/accessproposals/{proposalId}:resolve`
- `get(fileId:proposalId:_:)`: `GET /drive/v3/files/{fileId}/accessproposals/{proposalId}`
- `list(fileId:_:)`: `GET /drive/v3/files/{fileId}/accessproposals`

### `GoogleDriveContracts.API.Files.Approvals`

- `approve(fileId:approvalId:_:_:)`: `POST /drive/v3/files/{fileId}/approvals/{approvalId}:approve`
- `cancel(fileId:approvalId:_:_:)`: `POST /drive/v3/files/{fileId}/approvals/{approvalId}:cancel`
- `comment(fileId:approvalId:_:_:)`: `POST /drive/v3/files/{fileId}/approvals/{approvalId}:comment`
- `decline(fileId:approvalId:_:_:)`: `POST /drive/v3/files/{fileId}/approvals/{approvalId}:decline`
- `reassign(fileId:approvalId:_:_:)`: `POST /drive/v3/files/{fileId}/approvals/{approvalId}:reassign`
- `get(fileId:approvalId:_:)`: `GET /drive/v3/files/{fileId}/approvals/{approvalId}`
- `list(fileId:_:)`: `GET /drive/v3/files/{fileId}/approvals`
- `start(fileId:_:_:)`: `POST /drive/v3/files/{fileId}/approvals:start`

### `GoogleDriveContracts.API.Files.Comments`

- `list(fileId:_:)`: `GET /drive/v3/files/{fileId}/comments`
- `create(fileId:_:_:)`: `POST /drive/v3/files/{fileId}/comments`
- `get(fileId:commentId:_:)`: `GET /drive/v3/files/{fileId}/comments/{commentId}`
- `update(fileId:commentId:_:_:)`: `PATCH /drive/v3/files/{fileId}/comments/{commentId}`
- `delete(fileId:commentId:)`: `DELETE /drive/v3/files/{fileId}/comments/{commentId}`

### `GoogleDriveContracts.API.Files.Comments.Replies`

- `list(fileId:commentId:_:)`: `GET /drive/v3/files/{fileId}/comments/{commentId}/replies`
- `create(fileId:commentId:_:_:)`: `POST /drive/v3/files/{fileId}/comments/{commentId}/replies`
- `get(fileId:commentId:replyId:_:)`: `GET /drive/v3/files/{fileId}/comments/{commentId}/replies/{replyId}`
- `update(fileId:commentId:replyId:_:_:)`: `PATCH /drive/v3/files/{fileId}/comments/{commentId}/replies/{replyId}`
- `delete(fileId:commentId:replyId:)`: `DELETE /drive/v3/files/{fileId}/comments/{commentId}/replies/{replyId}`

### `GoogleDriveContracts.API.Files.Download`

- `media(fileId:_:_:)`: `GET /drive/v3/files/{fileId}?alt=media`

### `GoogleDriveContracts.API.Files.Export`

- `get(fileId:_:)`: `GET /drive/v3/files/{fileId}/export`

### `GoogleDriveContracts.API.Files.GenerateCseToken`

- `get(_:)`: `GET /drive/v3/files/generateCseToken`

### `GoogleDriveContracts.API.Files.GenerateIds`

- `get(_:)`: `GET /drive/v3/files/generateIds`

### `GoogleDriveContracts.API.Files.ListLabels`

- `get(fileId:_:)`: `GET /drive/v3/files/{fileId}/listLabels`

### `GoogleDriveContracts.API.Files.Permissions`

- `list(fileId:_:)`: `GET /drive/v3/files/{fileId}/permissions`
- `create(fileId:_:_:)`: `POST /drive/v3/files/{fileId}/permissions`
- `get(fileId:permissionId:_:)`: `GET /drive/v3/files/{fileId}/permissions/{permissionId}`
- `update(fileId:permissionId:_:_:)`: `PATCH /drive/v3/files/{fileId}/permissions/{permissionId}`
- `delete(fileId:permissionId:_:)`: `DELETE /drive/v3/files/{fileId}/permissions/{permissionId}`

### `GoogleDriveContracts.API.Files.Resumable`

- `create(_:_:_:)`: `POST /resumable/upload/drive/v3/files?uploadType=resumable`
- `update(fileId:_:_:_:)`: `PATCH /resumable/upload/drive/v3/files/{fileId}?uploadType=resumable`

### `GoogleDriveContracts.API.Files.Revisions`

- `get(fileId:revisionId:_:)`: `GET /drive/v3/files/{fileId}/revisions/{revisionId}`
- `update(fileId:revisionId:_:_:)`: `PATCH /drive/v3/files/{fileId}/revisions/{revisionId}`
- `delete(fileId:revisionId:)`: `DELETE /drive/v3/files/{fileId}/revisions/{revisionId}`
- `list(fileId:_:)`: `GET /drive/v3/files/{fileId}/revisions`

### `GoogleDriveContracts.API.Files.Revisions.Download`

- `media(fileId:revisionId:_:_:)`: `GET /drive/v3/files/{fileId}/revisions/{revisionId}?alt=media`

### `GoogleDriveContracts.API.Files.Trash`

- `empty(_:)`: `DELETE /drive/v3/files/trash`

### `GoogleDriveContracts.API.Files.Upload`

- `multipart(_:_:)`: `POST /upload/drive/v3/files?uploadType=multipart`
- `multipart(fileId:_:_:)`: `PATCH /upload/drive/v3/files/{fileId}?uploadType=multipart`
- `create(_:_:)`: `POST /upload/drive/v3/files?uploadType=media`
- `update(fileId:_:_:)`: `PATCH /upload/drive/v3/files/{fileId}?uploadType=media`

### `GoogleDriveContracts.API.Operations`

- `get(name:_:)`: `GET /drive/v3/operations/{name}`

### `GoogleDriveContracts.API.Resumable.Files.Create`

- `send(url:_:_:)`: `PUT`, route not read

### `GoogleDriveContracts.API.Resumable.Files.Update`

- `send(url:_:_:)`: `PUT`, route not read

### `GoogleDriveContracts.API.Teamdrives`

- `list(_:)`: `GET /drive/v3/teamdrives`
- `create(_:_:)`: `POST /drive/v3/teamdrives`
- `get(teamDriveId:_:)`: `GET /drive/v3/teamdrives/{teamDriveId}`
- `update(teamDriveId:_:_:)`: `PATCH /drive/v3/teamdrives/{teamDriveId}`
- `delete(teamDriveId:)`: `DELETE /drive/v3/teamdrives/{teamDriveId}`

## Laws

- `Google.Drive.API.Laws.reads(_:)`

## Left out

- Cancelling a resumable upload (`DELETE` on the session's address): Google drops an unfinished session after a week.
- Streaming: an upload takes the bytes of a part whole, and a download gives the bytes whole. A large file is sent and read in parts, with `Content-Range` and `Range`.
- The parameters that every Google method takes, other than `fields`: `alt`, `key`, `prettyPrint`, `quotaUser` and the like.
- Batch requests to `batch/drive/v3`.
- Signing in: the client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one.

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/drive.v3.json`](https://github.com/googleapis/discovery-artifact-manager/blob/master/discoveries/drive.v3.json) of googleapis/discovery-artifact-manager, unchanged by us. The weekly update copies it again, so the history of the file says when its copy was made. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.
