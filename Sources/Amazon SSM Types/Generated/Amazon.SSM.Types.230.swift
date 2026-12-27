import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationExecutionInputs: Hashable, Sendable, JSON.Coded {
        @Named("Parameters")
        public var parameters: [String: [String]]?
        @Named("TargetParameterName")
        public var targetParameterName: String?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("TargetMaps")
        public var targetMaps: [[String: [String]]]?
        @Named("TargetLocations")
        public var targetLocations: [Amazon.SSM.TargetLocation]?
        @Named("TargetLocationsURL")
        public var targetLocationsUrl: String?

        public init(
            parameters: [String: [String]]? = nil,
            targetParameterName: String? = nil,
            targets: [Amazon.SSM.Target]? = nil,
            targetMaps: [[String: [String]]]? = nil,
            targetLocations: [Amazon.SSM.TargetLocation]? = nil,
            targetLocationsUrl: String? = nil
        ) {
            self.parameters = parameters
            self.targetParameterName = targetParameterName
            self.targets = targets
            self.targetMaps = targetMaps
            self.targetLocations = targetLocations
            self.targetLocationsUrl = targetLocationsUrl
        }
    }
}
