public import Google_Drive

extension Google.Drive.API.Files.Comments.Replies {
    public enum Laws {}
}

extension Google.Drive.API.Files.Comments.Replies.Laws {
    public static func reads(_ call: Google.Drive.API.Files.Comments.Replies.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Files.Comments.Replies.router)
    }
}
