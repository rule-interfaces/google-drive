public import Google_Drive

extension Google.Drive.API.Files.GenerateCseToken {
    public enum Laws {}
}

extension Google.Drive.API.Files.GenerateCseToken.Laws {
    public static func reads(_ call: Google.Drive.API.Files.GenerateCseToken.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Drive.API.Files.GenerateCseToken.router)
    }
}
