public import Google_Drive

extension Google.Drive.API.Files.Comments {
    public enum Laws {}
}

extension Google.Drive.API.Files.Comments.Laws {
    public static func reads(_ call: Google.Drive.API.Files.Comments.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Files.Comments.router)
    }
}
