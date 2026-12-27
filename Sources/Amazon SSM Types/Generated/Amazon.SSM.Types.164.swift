import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchRule: Hashable, Sendable, JSON.Coded {
        @Named("PatchFilterGroup")
        public var patchFilterGroup: Amazon.SSM.PatchFilterGroup
        @Named("ComplianceLevel")
        public var complianceLevel: Amazon.SSM.PatchRule.ComplianceLevel?
        @Named("ApproveAfterDays")
        public var approveAfterDays: Int32?
        @Named("ApproveUntilDate")
        public var approveUntilDate: String?
        @Named("EnableNonSecurity")
        public var enableNonSecurity: Bool?

        public init(
            patchFilterGroup: Amazon.SSM.PatchFilterGroup,
            complianceLevel: Amazon.SSM.PatchRule.ComplianceLevel? = nil,
            approveAfterDays: Int32? = nil,
            approveUntilDate: String? = nil,
            enableNonSecurity: Bool? = nil
        ) {
            self.patchFilterGroup = patchFilterGroup
            self.complianceLevel = complianceLevel
            self.approveAfterDays = approveAfterDays
            self.approveUntilDate = approveUntilDate
            self.enableNonSecurity = enableNonSecurity
        }
    }
}

extension Amazon.SSM.PatchRule.ComplianceLevel {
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

extension Amazon.SSM.PatchRule {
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
