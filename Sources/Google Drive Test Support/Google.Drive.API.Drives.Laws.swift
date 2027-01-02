public import Google_Drive

extension Google.Drive.API.Drives {
    public enum Laws {}
}

extension Google.Drive.API.Drives.Laws {
    public static func reads(_ call: Google.Drive.API.Drives.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Drives.router)
    }
}
