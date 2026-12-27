import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelMaintenanceWindowExecutionResult: Hashable, Sendable, JSON.Coded {
        @Named("WindowExecutionId")
        public var windowExecutionId: String?

        public init(windowExecutionId: String? = nil) {
            self.windowExecutionId = windowExecutionId
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrationMetadataItem: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String
        @Named("Value")
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
        }
    }
}
