public import Google_Drive

extension Google.Drive.API.Operations {
    public enum Laws {}
}

extension Google.Drive.API.Operations.Laws {
    public static func reads(_ call: Google.Drive.API.Operations.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Operations.router)
    }
}
