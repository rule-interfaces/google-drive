#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Drive
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleDriveContracts.API.Files.Upload.MultipartQuery.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Files.Upload.MultipartQuery.route) }
            Self.record("GoogleDriveContracts.API.Files.Upload.MultipartFileId.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Files.Upload.MultipartFileId.route) }
            Self.record("GoogleDriveContracts.API.Files.Upload.Create.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Files.Upload.Create.route) }
            Self.record("GoogleDriveContracts.API.Files.Upload.Update.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Files.Upload.Update.route) }
            Self.record("GoogleDriveContracts.API.Files.Download.Media.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Download.Media.route) }
            Self.record("GoogleDriveContracts.API.Files.Revisions.Download.Media.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Revisions.Download.Media.route) }
            Self.record("GoogleDriveContracts.API.Files.Revisions.Get.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Revisions.Get.route) }
            Self.record("GoogleDriveContracts.API.Files.Revisions.Update.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Revisions.Update.route) }
            Self.record("GoogleDriveContracts.API.Files.Revisions.Delete.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Revisions.Delete.route) }
            Self.record("GoogleDriveContracts.API.Files.Revisions.List.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Revisions.List.route) }
            Self.record("GoogleDriveContracts.API.Files.Accessproposals.Get.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Accessproposals.Get.route) }
            Self.record("GoogleDriveContracts.API.Files.Accessproposals.List.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Accessproposals.List.route) }
            Self.record("GoogleDriveContracts.API.Files.Accessproposals.Resolve.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Accessproposals.Resolve.route) }
            Self.record("GoogleDriveContracts.API.Files.Approvals.Approve.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Approvals.Approve.route) }
            Self.record("GoogleDriveContracts.API.Files.Approvals.Cancel.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Approvals.Cancel.route) }
            Self.record("GoogleDriveContracts.API.Files.Approvals.Comment.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Approvals.Comment.route) }
            Self.record("GoogleDriveContracts.API.Files.Approvals.Decline.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Approvals.Decline.route) }
            Self.record("GoogleDriveContracts.API.Files.Approvals.Get.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Approvals.Get.route) }
            Self.record("GoogleDriveContracts.API.Files.Approvals.List.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Approvals.List.route) }
            Self.record("GoogleDriveContracts.API.Files.Approvals.Reassign.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Approvals.Reassign.route) }
            Self.record("GoogleDriveContracts.API.Files.Approvals.Start.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Approvals.Start.route) }
            Self.record("GoogleDriveContracts.API.Files.Comments.Replies.List.route", expected: 4) { Benchmark.consume(GoogleDriveContracts.API.Files.Comments.Replies.List.route) }
            Self.record("GoogleDriveContracts.API.Files.Comments.Replies.Create.route", expected: 4) { Benchmark.consume(GoogleDriveContracts.API.Files.Comments.Replies.Create.route) }
            Self.record("GoogleDriveContracts.API.Files.Comments.Replies.Get.route", expected: 4) { Benchmark.consume(GoogleDriveContracts.API.Files.Comments.Replies.Get.route) }
            Self.record("GoogleDriveContracts.API.Files.Comments.Replies.Update.route", expected: 4) { Benchmark.consume(GoogleDriveContracts.API.Files.Comments.Replies.Update.route) }
            Self.record("GoogleDriveContracts.API.Files.Comments.Replies.Delete.route", expected: 4) { Benchmark.consume(GoogleDriveContracts.API.Files.Comments.Replies.Delete.route) }
            Self.record("GoogleDriveContracts.API.Files.Comments.List.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Comments.List.route) }
            Self.record("GoogleDriveContracts.API.Files.Comments.Create.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Comments.Create.route) }
            Self.record("GoogleDriveContracts.API.Files.Comments.Get.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Comments.Get.route) }
            Self.record("GoogleDriveContracts.API.Files.Comments.Update.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Comments.Update.route) }
            Self.record("GoogleDriveContracts.API.Files.Comments.Delete.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Comments.Delete.route) }
            Self.record("GoogleDriveContracts.API.Files.Resumable.Create.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Files.Resumable.Create.route) }
            Self.record("GoogleDriveContracts.API.Files.Resumable.Update.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Files.Resumable.Update.route) }
            Self.record("GoogleDriveContracts.API.Files.Trash.Empty.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Files.Trash.Empty.route) }
            Self.record("GoogleDriveContracts.API.Files.Export.Get.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Export.Get.route) }
            Self.record("GoogleDriveContracts.API.Files.GenerateCseToken.Get.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.GenerateCseToken.Get.route) }
            Self.record("GoogleDriveContracts.API.Files.GenerateIds.Get.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Files.GenerateIds.Get.route) }
            Self.record("GoogleDriveContracts.API.Files.ListLabels.Get.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.ListLabels.Get.route) }
            Self.record("GoogleDriveContracts.API.Files.Permissions.List.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Permissions.List.route) }
            Self.record("GoogleDriveContracts.API.Files.Permissions.Create.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Permissions.Create.route) }
            Self.record("GoogleDriveContracts.API.Files.Permissions.Get.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Permissions.Get.route) }
            Self.record("GoogleDriveContracts.API.Files.Permissions.Update.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Permissions.Update.route) }
            Self.record("GoogleDriveContracts.API.Files.Permissions.Delete.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Permissions.Delete.route) }
            Self.record("GoogleDriveContracts.API.Files.Copy.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Copy.route) }
            Self.record("GoogleDriveContracts.API.Files.List.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Files.List.route) }
            Self.record("GoogleDriveContracts.API.Files.Create.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Files.Create.route) }
            Self.record("GoogleDriveContracts.API.Files.Get.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Get.route) }
            Self.record("GoogleDriveContracts.API.Files.Update.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Files.Update.route) }
            Self.record("GoogleDriveContracts.API.Files.Delete.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Delete.route) }
            Self.record("GoogleDriveContracts.API.Files.DownloadFileId.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.DownloadFileId.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleDriveContracts.API.Files.ModifyLabels.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.ModifyLabels.route) }
            Self.record("GoogleDriveContracts.API.Files.Watch.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Files.Watch.route) }
            Self.record("GoogleDriveContracts.API.About.Get.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.About.Get.route) }
            Self.record("GoogleDriveContracts.API.Apps.Get.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Apps.Get.route) }
            Self.record("GoogleDriveContracts.API.Apps.List.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Apps.List.route) }
            Self.record("GoogleDriveContracts.API.Changes.StartPageToken.Get.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Changes.StartPageToken.Get.route) }
            Self.record("GoogleDriveContracts.API.Changes.Watch.Create.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Changes.Watch.Create.route) }
            Self.record("GoogleDriveContracts.API.Changes.List.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Changes.List.route) }
            Self.record("GoogleDriveContracts.API.Channels.Stop.Create.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Channels.Stop.Create.route) }
            Self.record("GoogleDriveContracts.API.Drives.List.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Drives.List.route) }
            Self.record("GoogleDriveContracts.API.Drives.Create.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Drives.Create.route) }
            Self.record("GoogleDriveContracts.API.Drives.Get.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Drives.Get.route) }
            Self.record("GoogleDriveContracts.API.Drives.Update.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Drives.Update.route) }
            Self.record("GoogleDriveContracts.API.Drives.Delete.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Drives.Delete.route) }
            Self.record("GoogleDriveContracts.API.Drives.Hide.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Drives.Hide.route) }
            Self.record("GoogleDriveContracts.API.Drives.Unhide.route", expected: 3) { Benchmark.consume(GoogleDriveContracts.API.Drives.Unhide.route) }
            Self.record("GoogleDriveContracts.API.Resumable.Files.Create.Send.route", expected: 1) { Benchmark.consume(GoogleDriveContracts.API.Resumable.Files.Create.Send.route) }
            Self.record("GoogleDriveContracts.API.Resumable.Files.Update.Send.route", expected: 1) { Benchmark.consume(GoogleDriveContracts.API.Resumable.Files.Update.Send.route) }
            Self.record("GoogleDriveContracts.API.Operations.Get.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Operations.Get.route) }
            Self.record("GoogleDriveContracts.API.Teamdrives.List.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Teamdrives.List.route) }
            Self.record("GoogleDriveContracts.API.Teamdrives.Create.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Teamdrives.Create.route) }
            Self.record("GoogleDriveContracts.API.Teamdrives.Get.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Teamdrives.Get.route) }
            Self.record("GoogleDriveContracts.API.Teamdrives.Update.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Teamdrives.Update.route) }
            Self.record("GoogleDriveContracts.API.Teamdrives.Delete.route", expected: 2) { Benchmark.consume(GoogleDriveContracts.API.Teamdrives.Delete.route) }
        }
    }
#endif
