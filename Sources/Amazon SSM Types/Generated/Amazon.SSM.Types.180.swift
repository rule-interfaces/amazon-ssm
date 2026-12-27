import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchComplianceData: Hashable, Sendable, JSON.Coded {
        @Named("Title")
        public var title: String
        @Named("KBId")
        public var kbid: String
        @Named("Classification")
        public var classification: String
        @Named("Severity")
        public var severity: String
        @Named("State")
        public var state: Amazon.SSM.PatchComplianceData.State
        @Named("InstalledTime")
        public var installedTime: Double
        @Named("CVEIds")
        public var cveIds: String?

        public init(title: String, kbid: String, classification: String, severity: String, state: Amazon.SSM.PatchComplianceData.State, installedTime: Double, cveIds: String? = nil) {
            self.title = title
            self.kbid = kbid
            self.classification = classification
            self.severity = severity
            self.state = state
            self.installedTime = installedTime
            self.cveIds = cveIds
        }
    }
}

extension Amazon.SSM.PatchComplianceData.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INSTALLED": .installed
            case "INSTALLED_OTHER": .installedOther
            case "INSTALLED_PENDING_REBOOT": .installedPendingReboot
            case "INSTALLED_REJECTED": .installedRejected
            case "MISSING": .missing
            case "NOT_APPLICABLE": .notApplicable
            case "FAILED": .failed
            case "AVAILABLE_SECURITY_UPDATE": .availableSecurityUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .installed: "INSTALLED"
        case .installedOther: "INSTALLED_OTHER"
        case .installedPendingReboot: "INSTALLED_PENDING_REBOOT"
        case .installedRejected: "INSTALLED_REJECTED"
        case .missing: "MISSING"
        case .notApplicable: "NOT_APPLICABLE"
        case .failed: "FAILED"
        case .availableSecurityUpdate: "AVAILABLE_SECURITY_UPDATE"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.PatchComplianceData {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installed
        case installedOther
        case installedPendingReboot
        case installedRejected
        case missing
        case notApplicable
        case failed
        case availableSecurityUpdate
        case other(String)
    }
}
