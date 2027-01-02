public import Google_Drive

extension Google.Drive.API.Files.Approvals {
    public enum Laws {}
}

extension Google.Drive.API.Files.Approvals.Laws {
    public static func reads(_ call: Google.Drive.API.Files.Approvals.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Files.Approvals.router)
    }
}
