import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: Amazon.SSM.PatchFilter.Key
        @Named("Values")
        public var values: [String]

        public init(key: Amazon.SSM.PatchFilter.Key, values: [String]) {
            self.key = key
            self.values = values
        }
    }
}

extension Amazon.SSM.PatchFilter.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ARCH": .arch
            case "ADVISORY_ID": .advisoryId
            case "BUGZILLA_ID": .bugzillaId
            case "PATCH_SET": .patchSet
            case "PRODUCT": .product
            case "PRODUCT_FAMILY": .productFamily
            case "CLASSIFICATION": .classification
            case "CVE_ID": .cveId
            case "EPOCH": .epoch
            case "MSRC_SEVERITY": .msrcSeverity
            case "NAME": .name
            case "PATCH_ID": .patchId
            case "SECTION": .section
            case "PRIORITY": .priority
            case "REPOSITORY": .repository
            case "RELEASE": .release
            case "SEVERITY": .severity
            case "SECURITY": .security
            case "VERSION": .version
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arch: "ARCH"
        case .advisoryId: "ADVISORY_ID"
        case .bugzillaId: "BUGZILLA_ID"
        case .patchSet: "PATCH_SET"
        case .product: "PRODUCT"
        case .productFamily: "PRODUCT_FAMILY"
        case .classification: "CLASSIFICATION"
        case .cveId: "CVE_ID"
        case .epoch: "EPOCH"
        case .msrcSeverity: "MSRC_SEVERITY"
        case .name: "NAME"
        case .patchId: "PATCH_ID"
        case .section: "SECTION"
        case .priority: "PRIORITY"
        case .repository: "REPOSITORY"
        case .release: "RELEASE"
        case .severity: "SEVERITY"
        case .security: "SECURITY"
        case .version: "VERSION"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.PatchFilter {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arch
        case advisoryId
        case bugzillaId
        case patchSet
        case product
        case productFamily
        case classification
        case cveId
        case epoch
        case msrcSeverity
        case name
        case patchId
        case section
        case priority
        case repository
        case release
        case severity
        case security
        case version
        case other(String)
    }
}
