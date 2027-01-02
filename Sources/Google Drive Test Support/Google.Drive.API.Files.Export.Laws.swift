public import Google_Drive

extension Google.Drive.API.Files.Export {
    public enum Laws {}
}

extension Google.Drive.API.Files.Export.Laws {
    public static func reads(_ call: Google.Drive.API.Files.Export.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Files.Export.router)
    }
}
