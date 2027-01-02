public import Google_Drive

extension Google.Drive.API.Apps {
    public enum Laws {}
}

extension Google.Drive.API.Apps.Laws {
    public static func reads(_ call: Google.Drive.API.Apps.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Apps.router)
    }
}
