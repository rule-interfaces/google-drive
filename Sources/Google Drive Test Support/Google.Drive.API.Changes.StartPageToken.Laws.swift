public import Google_Drive

extension Google.Drive.API.Changes.StartPageToken {
    public enum Laws {}
}

extension Google.Drive.API.Changes.StartPageToken.Laws {
    public static func reads(_ call: Google.Drive.API.Changes.StartPageToken.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Changes.StartPageToken.router)
    }
}
