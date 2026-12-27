import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendCommandResult: Hashable, Sendable, JSON.Coded {
        @Named("Command")
        public var command: Amazon.SSM.Command?

        public init(command: Amazon.SSM.Command? = nil) {
            self.command = command
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartAccessRequestResponse: Hashable, Sendable, JSON.Coded {
        @Named("AccessRequestId")
        public var accessRequestId: String?

        public init(accessRequestId: String? = nil) {
            self.accessRequestId = accessRequestId
        }
    }
}
