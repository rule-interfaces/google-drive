public import Google_Drive

extension Google.Drive.API {
    public enum Laws {}
}

extension Google.Drive.API.Laws {
    public static func reads(_ call: Google.Drive.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.router)
    }
}
