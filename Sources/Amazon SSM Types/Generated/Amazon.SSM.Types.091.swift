import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPatchBaselineResult: Hashable, Sendable, JSON.Coded {
        @Named("BaselineId")
        public var baselineId: String?
        @Named("Name")
        public var name: String?
        @Named("OperatingSystem")
        public var operatingSystem: Amazon.SSM.GetPatchBaselineResult.OperatingSystem?
        @Named("GlobalFilters")
        public var globalFilters: Amazon.SSM.PatchFilterGroup?
        @Named("ApprovalRules")
        public var approvalRules: Amazon.SSM.PatchRuleGroup?
        @Named("ApprovedPatches")
        public var approvedPatches: [String]?
        @Named("ApprovedPatchesComplianceLevel")
        public var approvedPatchesComplianceLevel: Amazon.SSM.GetPatchBaselineResult.ApprovedPatchesComplianceLevel?
        @Named("ApprovedPatchesEnableNonSecurity")
        public var approvedPatchesEnableNonSecurity: Bool?
        @Named("RejectedPatches")
        public var rejectedPatches: [String]?
        @Named("RejectedPatchesAction")
        public var rejectedPatchesAction: Amazon.SSM.GetPatchBaselineResult.RejectedPatchesAction?
        @Named("PatchGroups")
        public var patchGroups: [String]?
        @Named("CreatedDate")
        public var createdDate: Double?
        @Named("ModifiedDate")
        public var modifiedDate: Double?
        @Named("Description")
        public var description: String?
        @Named("Sources")
        public var sources: [Amazon.SSM.PatchSource]?
        @Named("AvailableSecurityUpdatesComplianceStatus")
        public var availableSecurityUpdatesComplianceStatus: Amazon.SSM.GetPatchBaselineResult.AvailableSecurityUpdatesComplianceStatus?

        public init(
            baselineId: String? = nil,
            name: String? = nil,
            operatingSystem: Amazon.SSM.GetPatchBaselineResult.OperatingSystem? = nil,
            globalFilters: Amazon.SSM.PatchFilterGroup? = nil,
            approvalRules: Amazon.SSM.PatchRuleGroup? = nil,
            approvedPatches: [String]? = nil,
            approvedPatchesComplianceLevel: Amazon.SSM.GetPatchBaselineResult.ApprovedPatchesComplianceLevel? = nil,
            approvedPatchesEnableNonSecurity: Bool? = nil,
            rejectedPatches: [String]? = nil,
            rejectedPatchesAction: Amazon.SSM.GetPatchBaselineResult.RejectedPatchesAction? = nil,
            patchGroups: [String]? = nil,
            createdDate: Double? = nil,
            modifiedDate: Double? = nil,
            description: String? = nil,
            sources: [Amazon.SSM.PatchSource]? = nil,
            availableSecurityUpdatesComplianceStatus: Amazon.SSM.GetPatchBaselineResult.AvailableSecurityUpdatesComplianceStatus? = nil
        ) {
            self.baselineId = baselineId
            self.name = name
            self.operatingSystem = operatingSystem
            self.globalFilters = globalFilters
            self.approvalRules = approvalRules
            self.approvedPatches = approvedPatches
            self.approvedPatchesComplianceLevel = approvedPatchesComplianceLevel
            self.approvedPatchesEnableNonSecurity = approvedPatchesEnableNonSecurity
            self.rejectedPatches = rejectedPatches
            self.rejectedPatchesAction = rejectedPatchesAction
            self.patchGroups = patchGroups
            self.createdDate = createdDate
            self.modifiedDate = modifiedDate
            self.description = description
            self.sources = sources
            self.availableSecurityUpdatesComplianceStatus = availableSecurityUpdatesComplianceStatus
        }
    }
}

extension Amazon.SSM.GetPatchBaselineResult.OperatingSystem {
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

extension Amazon.SSM.GetPatchBaselineResult.ApprovedPatchesComplianceLevel {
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

extension Amazon.SSM.GetPatchBaselineResult.RejectedPatchesAction {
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

extension Amazon.SSM.GetPatchBaselineResult.AvailableSecurityUpdatesComplianceStatus {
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

extension Amazon.SSM.GetPatchBaselineResult {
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

extension Amazon.SSM.GetPatchBaselineResult {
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

extension Amazon.SSM.GetPatchBaselineResult {
    public enum RejectedPatchesAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowAsDependency
        case block
        case other(String)
    }
}

extension Amazon.SSM.GetPatchBaselineResult {
    public enum AvailableSecurityUpdatesComplianceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compliant
        case nonCompliant
        case other(String)
    }
}
