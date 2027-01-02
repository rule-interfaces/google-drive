public import Google_Drive

extension Google.Drive.API.Channels.Stop {
    public enum Laws {}
}

extension Google.Drive.API.Channels.Stop.Laws {
    public static func reads(_ call: Google.Drive.API.Channels.Stop.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Channels.Stop.router)
    }
}
