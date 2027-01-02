public import Google_Drive

extension Google.Drive.API.Files.ListLabels {
    public enum Laws {}
}

extension Google.Drive.API.Files.ListLabels.Laws {
    public static func reads(_ call: Google.Drive.API.Files.ListLabels.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Files.ListLabels.router)
    }
}
