import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAutomationExecutionResult: Hashable, Sendable, JSON.Coded {
        @Named("AutomationExecution")
        public var automationExecution: Amazon.SSM.AutomationExecution?

        @inline(never)
        public init(automationExecution: Amazon.SSM.AutomationExecution? = nil) {
            self.automationExecution = automationExecution
        }
    }
}
