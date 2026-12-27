import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetLocation: Hashable, Sendable, JSON.Coded {
        @Named("Accounts")
        public var accounts: [String]?
        @Named("Regions")
        public var regions: [String]?
        @Named("TargetLocationMaxConcurrency")
        public var targetLocationMaxConcurrency: String?
        @Named("TargetLocationMaxErrors")
        public var targetLocationMaxErrors: String?
        @Named("ExecutionRoleName")
        public var executionRoleName: String?
        @Named("TargetLocationAlarmConfiguration")
        public var targetLocationAlarmConfiguration: Amazon.SSM.AlarmConfiguration?
        @Named("IncludeChildOrganizationUnits")
        public var includeChildOrganizationUnits: Bool?
        @Named("ExcludeAccounts")
        public var excludeAccounts: [String]?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("TargetsMaxConcurrency")
        public var targetsMaxConcurrency: String?
        @Named("TargetsMaxErrors")
        public var targetsMaxErrors: String?

        public init(
            accounts: [String]? = nil,
            regions: [String]? = nil,
            targetLocationMaxConcurrency: String? = nil,
            targetLocationMaxErrors: String? = nil,
            executionRoleName: String? = nil,
            targetLocationAlarmConfiguration: Amazon.SSM.AlarmConfiguration? = nil,
            includeChildOrganizationUnits: Bool? = nil,
            excludeAccounts: [String]? = nil,
            targets: [Amazon.SSM.Target]? = nil,
            targetsMaxConcurrency: String? = nil,
            targetsMaxErrors: String? = nil
        ) {
            self.accounts = accounts
            self.regions = regions
            self.targetLocationMaxConcurrency = targetLocationMaxConcurrency
            self.targetLocationMaxErrors = targetLocationMaxErrors
            self.executionRoleName = executionRoleName
            self.targetLocationAlarmConfiguration = targetLocationAlarmConfiguration
            self.includeChildOrganizationUnits = includeChildOrganizationUnits
            self.excludeAccounts = excludeAccounts
            self.targets = targets
            self.targetsMaxConcurrency = targetsMaxConcurrency
            self.targetsMaxErrors = targetsMaxErrors
        }
    }
}
