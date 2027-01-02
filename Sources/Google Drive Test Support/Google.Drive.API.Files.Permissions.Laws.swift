public import Google_Drive

extension Google.Drive.API.Files.Permissions {
    public enum Laws {}
}

extension Google.Drive.API.Files.Permissions.Laws {
    public static func reads(_ call: Google.Drive.API.Files.Permissions.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Files.Permissions.router)
    }
}
