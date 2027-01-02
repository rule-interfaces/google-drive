public import Google_Drive

extension Google.Drive.API.Changes.Watch {
    public enum Laws {}
}

extension Google.Drive.API.Changes.Watch.Laws {
    public static func reads(_ call: Google.Drive.API.Changes.Watch.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Changes.Watch.router)
    }
}
