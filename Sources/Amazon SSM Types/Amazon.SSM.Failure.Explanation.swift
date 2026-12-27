import Coder_Macros
import JSON
import JSON_Macros

extension Amazon.SSM.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    struct Explanation: JSON.Coded, Hashable, Sendable {
        @Named("__type")
        var type: String?
        @Named("Message")
        var message: String?
        @Named("message")
        var words: String?

        init(type: String? = nil, message: String? = nil, words: String? = nil) {
            self.type = type
            self.message = message
            self.words = words
        }
    }
}
