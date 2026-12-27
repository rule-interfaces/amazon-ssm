import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceDataSyncSourceWithState: Hashable, Sendable, JSON.Coded {
        @Named("SourceType")
        public var sourceType: String?
        @Named("AwsOrganizationsSource")
        public var awsOrganizationsSource: Amazon.SSM.ResourceDataSyncAwsOrganizationsSource?
        @Named("SourceRegions")
        public var sourceRegions: [String]?
        @Named("IncludeFutureRegions")
        public var includeFutureRegions: Bool?
        @Named("State")
        public var state: String?
        @Named("EnableAllOpsDataSources")
        public var enableAllOpsDataSources: Bool?

        public init(
            sourceType: String? = nil,
            awsOrganizationsSource: Amazon.SSM.ResourceDataSyncAwsOrganizationsSource? = nil,
            sourceRegions: [String]? = nil,
            includeFutureRegions: Bool? = nil,
            state: String? = nil,
            enableAllOpsDataSources: Bool? = nil
        ) {
            self.sourceType = sourceType
            self.awsOrganizationsSource = awsOrganizationsSource
            self.sourceRegions = sourceRegions
            self.includeFutureRegions = includeFutureRegions
            self.state = state
            self.enableAllOpsDataSources = enableAllOpsDataSources
        }
    }
}
