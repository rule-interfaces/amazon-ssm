import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComplianceItemEntry: Hashable, Sendable, JSON.Coded {
        @Named("Severity")
        public var severity: Amazon.SSM.ComplianceItemEntry.Severity
        @Named("Status")
        public var status: Amazon.SSM.ComplianceItemEntry.Status
        @Named("Id")
        public var id: String?
        @Named("Title")
        public var title: String?
        @Named("Details")
        public var details: [String: String]?

        public init(severity: Amazon.SSM.ComplianceItemEntry.Severity, status: Amazon.SSM.ComplianceItemEntry.Status, id: String? = nil, title: String? = nil, details: [String: String]? = nil) {
            self.severity = severity
            self.status = status
            self.id = id
            self.title = title
            self.details = details
        }
    }
}

extension Amazon.SSM.ComplianceItemEntry.Severity {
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

extension Amazon.SSM.ComplianceItemEntry.Status {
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

extension Amazon.SSM.ComplianceItemEntry {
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

extension Amazon.SSM.ComplianceItemEntry {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compliant
        case nonCompliant
        case other(String)
    }
}
