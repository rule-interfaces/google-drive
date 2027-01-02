public import Google_Drive

extension Google.Drive.API.Channels {
    public enum Laws {}
}

extension Google.Drive.API.Channels.Laws {
    public static func reads(_ call: Google.Drive.API.Channels.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Channels.router)
    }
}
