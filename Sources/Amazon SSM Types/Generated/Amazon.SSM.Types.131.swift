import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowTaskInvocationParameters: Hashable, Sendable, JSON.Coded {
        @Named("RunCommand")
        public var runCommand: Amazon.SSM.MaintenanceWindowRunCommandParameters?
        @Named("Automation")
        public var automation: Amazon.SSM.MaintenanceWindowAutomationParameters?
        @Named("StepFunctions")
        public var stepFunctions: Amazon.SSM.MaintenanceWindowStepFunctionsParameters?
        @Named("Lambda")
        public var lambda: Amazon.SSM.MaintenanceWindowLambdaParameters?

        public init(
            runCommand: Amazon.SSM.MaintenanceWindowRunCommandParameters? = nil,
            automation: Amazon.SSM.MaintenanceWindowAutomationParameters? = nil,
            stepFunctions: Amazon.SSM.MaintenanceWindowStepFunctionsParameters? = nil,
            lambda: Amazon.SSM.MaintenanceWindowLambdaParameters? = nil
        ) {
            self.runCommand = runCommand
            self.automation = automation
            self.stepFunctions = stepFunctions
            self.lambda = lambda
        }
    }
}
