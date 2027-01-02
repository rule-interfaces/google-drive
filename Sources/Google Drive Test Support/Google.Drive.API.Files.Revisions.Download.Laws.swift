public import Google_Drive

extension Google.Drive.API.Files.Revisions.Download {
    public enum Laws {}
}

extension Google.Drive.API.Files.Revisions.Download.Laws {
    public static func reads(_ call: Google.Drive.API.Files.Revisions.Download.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Files.Revisions.Download.router)
    }
}
