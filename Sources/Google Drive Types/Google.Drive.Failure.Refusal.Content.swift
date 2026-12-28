import JSON
import JSON_Macros

extension Google.Drive.Failure.Refusal {
    @Coded
    struct Content: JSON.Coded {
        var error: Google.Drive.Failure.Explanation
    }
}
