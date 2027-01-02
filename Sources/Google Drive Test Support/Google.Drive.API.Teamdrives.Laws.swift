public import Google_Drive

extension Google.Drive.API.Teamdrives {
    public enum Laws {}
}

extension Google.Drive.API.Teamdrives.Laws {
    public static func reads(_ call: Google.Drive.API.Teamdrives.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Teamdrives.router)
    }
}
