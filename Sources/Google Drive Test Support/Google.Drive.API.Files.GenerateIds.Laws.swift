public import Google_Drive

extension Google.Drive.API.Files.GenerateIds {
    public enum Laws {}
}

extension Google.Drive.API.Files.GenerateIds.Laws {
    public static func reads(_ call: Google.Drive.API.Files.GenerateIds.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Files.GenerateIds.router)
    }
}
