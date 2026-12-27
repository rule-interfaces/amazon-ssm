import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceComplianceSummaryItem: Hashable, Sendable, JSON.Coded {
        @Named("ComplianceType")
        public var complianceType: String?
        @Named("ResourceType")
        public var resourceType: String?
        @Named("ResourceId")
        public var resourceId: String?
        @Named("Status")
        public var status: Amazon.SSM.ResourceComplianceSummaryItem.Status?
        @Named("OverallSeverity")
        public var overallSeverity: Amazon.SSM.ResourceComplianceSummaryItem.OverallSeverity?
        @Named("ExecutionSummary")
        public var executionSummary: Amazon.SSM.ComplianceExecutionSummary?
        @Named("CompliantSummary")
        public var compliantSummary: Amazon.SSM.CompliantSummary?
        @Named("NonCompliantSummary")
        public var nonCompliantSummary: Amazon.SSM.NonCompliantSummary?

        public init(
            complianceType: String? = nil,
            resourceType: String? = nil,
            resourceId: String? = nil,
            status: Amazon.SSM.ResourceComplianceSummaryItem.Status? = nil,
            overallSeverity: Amazon.SSM.ResourceComplianceSummaryItem.OverallSeverity? = nil,
            executionSummary: Amazon.SSM.ComplianceExecutionSummary? = nil,
            compliantSummary: Amazon.SSM.CompliantSummary? = nil,
            nonCompliantSummary: Amazon.SSM.NonCompliantSummary? = nil
        ) {
            self.complianceType = complianceType
            self.resourceType = resourceType
            self.resourceId = resourceId
            self.status = status
            self.overallSeverity = overallSeverity
            self.executionSummary = executionSummary
            self.compliantSummary = compliantSummary
            self.nonCompliantSummary = nonCompliantSummary
        }
    }
}

extension Amazon.SSM.ResourceComplianceSummaryItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLIANT": .compliant
            case "NON_COMPLIANT": .nonCompliant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .compliant: "COMPLIANT"
        case .nonCompliant: "NON_COMPLIANT"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.ResourceComplianceSummaryItem.OverallSeverity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CRITICAL": .critical
            case "HIGH": .high
            case "MEDIUM": .medium
            case "LOW": .low
            case "INFORMATIONAL": .informational
            case "UNSPECIFIED": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "CRITICAL"
        case .high: "HIGH"
        case .medium: "MEDIUM"
        case .low: "LOW"
        case .informational: "INFORMATIONAL"
        case .unspecified: "UNSPECIFIED"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.ResourceComplianceSummaryItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compliant
        case nonCompliant
        case other(String)
    }
}

extension Amazon.SSM.ResourceComplianceSummaryItem {
    public enum OverallSeverity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case informational
        case unspecified
        case other(String)
    }
}
