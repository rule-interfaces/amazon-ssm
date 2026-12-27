import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceDataSyncSource: Hashable, Sendable, JSON.Coded {
        @Named("SourceType")
        public var sourceType: String
        @Named("SourceRegions")
        public var sourceRegions: [String]
        @Named("AwsOrganizationsSource")
        public var awsOrganizationsSource: Amazon.SSM.ResourceDataSyncAwsOrganizationsSource?
        @Named("IncludeFutureRegions")
        public var includeFutureRegions: Bool?
        @Named("EnableAllOpsDataSources")
        public var enableAllOpsDataSources: Bool?

        public init(
            sourceType: String,
            sourceRegions: [String],
            awsOrganizationsSource: Amazon.SSM.ResourceDataSyncAwsOrganizationsSource? = nil,
            includeFutureRegions: Bool? = nil,
            enableAllOpsDataSources: Bool? = nil
        ) {
            self.sourceType = sourceType
            self.sourceRegions = sourceRegions
            self.awsOrganizationsSource = awsOrganizationsSource
            self.includeFutureRegions = includeFutureRegions
            self.enableAllOpsDataSources = enableAllOpsDataSources
        }
    }
}
