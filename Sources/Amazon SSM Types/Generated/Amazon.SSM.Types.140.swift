import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartChangeRequestExecutionResult: Hashable, Sendable, JSON.Coded {
        @Named("AutomationExecutionId")
        public var automationExecutionId: String?

        public init(automationExecutionId: String? = nil) {
            self.automationExecutionId = automationExecutionId
        }
    }
}
