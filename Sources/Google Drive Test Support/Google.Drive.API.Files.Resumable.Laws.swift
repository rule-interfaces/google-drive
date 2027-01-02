public import Google_Drive

extension Google.Drive.API.Files.Resumable {
    public enum Laws {}
}

extension Google.Drive.API.Files.Resumable.Laws {
    public static func reads(_ call: Google.Drive.API.Files.Resumable.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Files.Resumable.router)
    }
}
