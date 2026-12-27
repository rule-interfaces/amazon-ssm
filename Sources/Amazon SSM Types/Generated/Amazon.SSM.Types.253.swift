import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationExecutionPreview: Hashable, Sendable, JSON.Coded {
        @Named("StepPreviews")
        public var stepPreviews: [String: Int32]?
        @Named("Regions")
        public var regions: [String]?
        @Named("TargetPreviews")
        public var targetPreviews: [Amazon.SSM.TargetPreview]?
        @Named("TotalAccounts")
        public var totalAccounts: Int32?

        public init(stepPreviews: [String: Int32]? = nil, regions: [String]? = nil, targetPreviews: [Amazon.SSM.TargetPreview]? = nil, totalAccounts: Int32? = nil) {
            self.stepPreviews = stepPreviews
            self.regions = regions
            self.targetPreviews = targetPreviews
            self.totalAccounts = totalAccounts
        }
    }
}
