public import Google_Drive

extension Google.Drive.API.Files.Upload {
    public enum Laws {}
}

extension Google.Drive.API.Files.Upload.Laws {
    public static func reads(_ call: Google.Drive.API.Files.Upload.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Files.Upload.router)
    }
}
