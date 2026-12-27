import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BaselineOverride: Hashable, Sendable, JSON.Coded {
        @Named("OperatingSystem")
        public var operatingSystem: Amazon.SSM.BaselineOverride.OperatingSystem?
        @Named("GlobalFilters")
        public var globalFilters: Amazon.SSM.PatchFilterGroup?
        @Named("ApprovalRules")
        public var approvalRules: Amazon.SSM.PatchRuleGroup?
        @Named("ApprovedPatches")
        public var approvedPatches: [String]?
        @Named("ApprovedPatchesComplianceLevel")
        public var approvedPatchesComplianceLevel: Amazon.SSM.BaselineOverride.ApprovedPatchesComplianceLevel?
        @Named("RejectedPatches")
        public var rejectedPatches: [String]?
        @Named("RejectedPatchesAction")
        public var rejectedPatchesAction: Amazon.SSM.BaselineOverride.RejectedPatchesAction?
        @Named("ApprovedPatchesEnableNonSecurity")
        public var approvedPatchesEnableNonSecurity: Bool?
        @Named("Sources")
        public var sources: [Amazon.SSM.PatchSource]?
        @Named("AvailableSecurityUpdatesComplianceStatus")
        public var availableSecurityUpdatesComplianceStatus: Amazon.SSM.BaselineOverride.AvailableSecurityUpdatesComplianceStatus?

        public init(
            operatingSystem: Amazon.SSM.BaselineOverride.OperatingSystem? = nil,
            globalFilters: Amazon.SSM.PatchFilterGroup? = nil,
            approvalRules: Amazon.SSM.PatchRuleGroup? = nil,
            approvedPatches: [String]? = nil,
            approvedPatchesComplianceLevel: Amazon.SSM.BaselineOverride.ApprovedPatchesComplianceLevel? = nil,
            rejectedPatches: [String]? = nil,
            rejectedPatchesAction: Amazon.SSM.BaselineOverride.RejectedPatchesAction? = nil,
            approvedPatchesEnableNonSecurity: Bool? = nil,
            sources: [Amazon.SSM.PatchSource]? = nil,
            availableSecurityUpdatesComplianceStatus: Amazon.SSM.BaselineOverride.AvailableSecurityUpdatesComplianceStatus? = nil
        ) {
            self.operatingSystem = operatingSystem
            self.globalFilters = globalFilters
            self.approvalRules = approvalRules
            self.approvedPatches = approvedPatches
            self.approvedPatchesComplianceLevel = approvedPatchesComplianceLevel
            self.rejectedPatches = rejectedPatches
            self.rejectedPatchesAction = rejectedPatchesAction
            self.approvedPatchesEnableNonSecurity = approvedPatchesEnableNonSecurity
            self.sources = sources
            self.availableSecurityUpdatesComplianceStatus = availableSecurityUpdatesComplianceStatus
        }
    }
}

extension Amazon.SSM.BaselineOverride.OperatingSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WINDOWS": .windows
            case "AMAZON_LINUX": .amazonLinux
            case "AMAZON_LINUX_2": .amazonLinux2
            case "AMAZON_LINUX_2022": .amazonLinux2022
            case "UBUNTU": .ubuntu
            case "REDHAT_ENTERPRISE_LINUX": .redhatEnterpriseLinux
            case "SUSE": .suse
            case "CENTOS": .centos
            case "ORACLE_LINUX": .oracleLinux
            case "DEBIAN": .debian
            case "MACOS": .macos
            case "RASPBIAN": .raspbian
            case "ROCKY_LINUX": .rockyLinux
            case "ALMA_LINUX": .almaLinux
            case "AMAZON_LINUX_2023": .amazonLinux2023
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "WINDOWS"
        case .amazonLinux: "AMAZON_LINUX"
        case .amazonLinux2: "AMAZON_LINUX_2"
        case .amazonLinux2022: "AMAZON_LINUX_2022"
        case .ubuntu: "UBUNTU"
        case .redhatEnterpriseLinux: "REDHAT_ENTERPRISE_LINUX"
        case .suse: "SUSE"
        case .centos: "CENTOS"
        case .oracleLinux: "ORACLE_LINUX"
        case .debian: "DEBIAN"
        case .macos: "MACOS"
        case .raspbian: "RASPBIAN"
        case .rockyLinux: "ROCKY_LINUX"
        case .almaLinux: "ALMA_LINUX"
        case .amazonLinux2023: "AMAZON_LINUX_2023"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.BaselineOverride.ApprovedPatchesComplianceLevel {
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

extension Amazon.SSM.BaselineOverride.RejectedPatchesAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW_AS_DEPENDENCY": .allowAsDependency
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowAsDependency: "ALLOW_AS_DEPENDENCY"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.BaselineOverride.AvailableSecurityUpdatesComplianceStatus {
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

extension Amazon.SSM.BaselineOverride {
    public enum OperatingSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case amazonLinux
        case amazonLinux2
        case amazonLinux2022
        case ubuntu
        case redhatEnterpriseLinux
        case suse
        case centos
        case oracleLinux
        case debian
        case macos
        case raspbian
        case rockyLinux
        case almaLinux
        case amazonLinux2023
        case other(String)
    }
}

extension Amazon.SSM.BaselineOverride {
    public enum ApprovedPatchesComplianceLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case informational
        case unspecified
        case other(String)
    }
}

extension Amazon.SSM.BaselineOverride {
    public enum RejectedPatchesAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAsDependency
        case block
        case other(String)
    }
}

extension Amazon.SSM.BaselineOverride {
    public enum AvailableSecurityUpdatesComplianceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compliant
        case nonCompliant
        case other(String)
    }
}
