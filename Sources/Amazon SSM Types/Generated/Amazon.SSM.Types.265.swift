import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationFindingScope: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Amazon.SSM.ValidationFindingScope.TypeValue?
        @Named("Id")
        public var id: String?

        public init(type: Amazon.SSM.ValidationFindingScope.TypeValue? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension Amazon.SSM.ValidationFindingScope.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "azure:tenant": .azureTenant
            case "azure:subscription": .azureSubscription
            case "gcp:organization": .gcpOrganization
            case "gcp:project": .gcpProject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .azureTenant: "azure:tenant"
        case .azureSubscription: "azure:subscription"
        case .gcpOrganization: "gcp:organization"
        case .gcpProject: "gcp:project"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.ValidationFindingScope {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case azureTenant
        case azureSubscription
        case gcpOrganization
        case gcpProject
        case other(String)
    }
}
