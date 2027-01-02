public import Google_Drive

extension Google.Drive.API.Resumable.Files.Create {
    public enum Laws {}
}

extension Google.Drive.API.Resumable.Files.Create.Laws {
    public static func reads(_ call: Google.Drive.API.Resumable.Files.Create.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Resumable.Files.Create.router)
    }
}
