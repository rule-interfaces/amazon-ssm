import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParentStepDetails: Hashable, Sendable, JSON.Coded {
        @Named("StepExecutionId")
        public var stepExecutionId: String?
        @Named("StepName")
        public var stepName: String?
        @Named("Action")
        public var action: String?
        @Named("Iteration")
        public var iteration: Int32?
        @Named("IteratorValue")
        public var iteratorValue: String?

        public init(stepExecutionId: String? = nil, stepName: String? = nil, action: String? = nil, iteration: Int32? = nil, iteratorValue: String? = nil) {
            self.stepExecutionId = stepExecutionId
            self.stepName = stepName
            self.action = action
            self.iteration = iteration
            self.iteratorValue = iteratorValue
        }
    }
}
