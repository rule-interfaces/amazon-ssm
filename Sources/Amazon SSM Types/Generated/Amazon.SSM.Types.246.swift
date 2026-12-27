import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchStatus: Hashable, Sendable, JSON.Coded {
        @Named("DeploymentStatus")
        public var deploymentStatus: Amazon.SSM.PatchStatus.DeploymentStatus?
        @Named("ComplianceLevel")
        public var complianceLevel: Amazon.SSM.PatchStatus.ComplianceLevel?
        @Named("ApprovalDate")
        public var approvalDate: Double?

        public init(deploymentStatus: Amazon.SSM.PatchStatus.DeploymentStatus? = nil, complianceLevel: Amazon.SSM.PatchStatus.ComplianceLevel? = nil, approvalDate: Double? = nil) {
            self.deploymentStatus = deploymentStatus
            self.complianceLevel = complianceLevel
            self.approvalDate = approvalDate
        }
    }
}

extension Amazon.SSM.PatchStatus.DeploymentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APPROVED": .approved
            case "PENDING_APPROVAL": .pendingApproval
            case "EXPLICIT_APPROVED": .explicitApproved
            case "EXPLICIT_REJECTED": .explicitRejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "APPROVED"
        case .pendingApproval: "PENDING_APPROVAL"
        case .explicitApproved: "EXPLICIT_APPROVED"
        case .explicitRejected: "EXPLICIT_REJECTED"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.PatchStatus.ComplianceLevel {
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

extension Amazon.SSM.PatchStatus {
    public enum DeploymentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case pendingApproval
        case explicitApproved
        case explicitRejected
        case other(String)
    }
}

extension Amazon.SSM.PatchStatus {
    public enum ComplianceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case informational
        case unspecified
        case other(String)
    }
}
