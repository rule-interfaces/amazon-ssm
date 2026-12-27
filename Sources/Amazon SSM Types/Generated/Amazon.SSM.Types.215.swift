import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComplianceItem: Hashable, Sendable, JSON.Coded {
        @Named("ComplianceType")
        public var complianceType: String?
        @Named("ResourceType")
        public var resourceType: String?
        @Named("ResourceId")
        public var resourceId: String?
        @Named("Id")
        public var id: String?
        @Named("Title")
        public var title: String?
        @Named("Status")
        public var status: Amazon.SSM.ComplianceItem.Status?
        @Named("Severity")
        public var severity: Amazon.SSM.ComplianceItem.Severity?
        @Named("ExecutionSummary")
        public var executionSummary: Amazon.SSM.ComplianceExecutionSummary?
        @Named("Details")
        public var details: [String: String]?

        public init(
            complianceType: String? = nil,
            resourceType: String? = nil,
            resourceId: String? = nil,
            id: String? = nil,
            title: String? = nil,
            status: Amazon.SSM.ComplianceItem.Status? = nil,
            severity: Amazon.SSM.ComplianceItem.Severity? = nil,
            executionSummary: Amazon.SSM.ComplianceExecutionSummary? = nil,
            details: [String: String]? = nil
        ) {
            self.complianceType = complianceType
            self.resourceType = resourceType
            self.resourceId = resourceId
            self.id = id
            self.title = title
            self.status = status
            self.severity = severity
            self.executionSummary = executionSummary
            self.details = details
        }
    }
}

extension Amazon.SSM.ComplianceItem.Status {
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

extension Amazon.SSM.ComplianceItem.Severity {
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

extension Amazon.SSM.ComplianceItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compliant
        case nonCompliant
        case other(String)
    }
}

extension Amazon.SSM.ComplianceItem {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case informational
        case unspecified
        case other(String)
    }
}
