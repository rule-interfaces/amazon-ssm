import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Runbook: Hashable, Sendable, JSON.Coded {
        @Named("DocumentName")
        public var documentName: String
        @Named("DocumentVersion")
        public var documentVersion: String?
        @Named("Parameters")
        public var parameters: [String: [String]]?
        @Named("TargetParameterName")
        public var targetParameterName: String?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("TargetMaps")
        public var targetMaps: [[String: [String]]]?
        @Named("MaxConcurrency")
        public var maxConcurrency: String?
        @Named("MaxErrors")
        public var maxErrors: String?
        @Named("TargetLocations")
        public var targetLocations: [Amazon.SSM.TargetLocation]?

        public init(
            documentName: String,
            documentVersion: String? = nil,
            parameters: [String: [String]]? = nil,
            targetParameterName: String? = nil,
            targets: [Amazon.SSM.Target]? = nil,
            targetMaps: [[String: [String]]]? = nil,
            maxConcurrency: String? = nil,
            maxErrors: String? = nil,
            targetLocations: [Amazon.SSM.TargetLocation]? = nil
        ) {
            self.documentName = documentName
            self.documentVersion = documentVersion
            self.parameters = parameters
            self.targetParameterName = targetParameterName
            self.targets = targets
            self.targetMaps = targetMaps
            self.maxConcurrency = maxConcurrency
            self.maxErrors = maxErrors
            self.targetLocations = targetLocations
        }
    }
}
