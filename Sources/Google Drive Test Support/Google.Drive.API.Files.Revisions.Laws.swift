public import Google_Drive

extension Google.Drive.API.Files.Revisions {
    public enum Laws {}
}

extension Google.Drive.API.Files.Revisions.Laws {
    public static func reads(_ call: Google.Drive.API.Files.Revisions.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Files.Revisions.router)
    }
}
