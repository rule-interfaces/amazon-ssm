import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComplianceSummaryItem: Hashable, Sendable, JSON.Coded {
        @Named("ComplianceType")
        public var complianceType: String?
        @Named("CompliantSummary")
        public var compliantSummary: Amazon.SSM.CompliantSummary?
        @Named("NonCompliantSummary")
        public var nonCompliantSummary: Amazon.SSM.NonCompliantSummary?

        public init(complianceType: String? = nil, compliantSummary: Amazon.SSM.CompliantSummary? = nil, nonCompliantSummary: Amazon.SSM.NonCompliantSummary? = nil) {
            self.complianceType = complianceType
            self.compliantSummary = compliantSummary
            self.nonCompliantSummary = nonCompliantSummary
        }
    }
}
