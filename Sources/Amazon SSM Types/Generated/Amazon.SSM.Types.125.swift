import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutInventoryResult: Hashable, Sendable, JSON.Coded {
        @Named("Message")
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}
