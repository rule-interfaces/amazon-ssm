import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchBaselineIdentity: Hashable, Sendable, JSON.Coded {
        @Named("BaselineId")
        public var baselineId: String?
        @Named("BaselineName")
        public var baselineName: String?
        @Named("OperatingSystem")
        public var operatingSystem: Amazon.SSM.PatchBaselineIdentity.OperatingSystem?
        @Named("BaselineDescription")
        public var baselineDescription: String?
        @Named("DefaultBaseline")
        public var defaultBaseline: Bool?

        public init(
            baselineId: String? = nil,
            baselineName: String? = nil,
            operatingSystem: Amazon.SSM.PatchBaselineIdentity.OperatingSystem? = nil,
            baselineDescription: String? = nil,
            defaultBaseline: Bool? = nil
        ) {
            self.baselineId = baselineId
            self.baselineName = baselineName
            self.operatingSystem = operatingSystem
            self.baselineDescription = baselineDescription
            self.defaultBaseline = defaultBaseline
        }
    }
}

extension Amazon.SSM.PatchBaselineIdentity.OperatingSystem {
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

extension Amazon.SSM.PatchBaselineIdentity {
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
