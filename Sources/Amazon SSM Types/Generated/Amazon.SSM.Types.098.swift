import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudConnectorFilter: Hashable, Sendable, JSON.Coded {
        @Named("FilterKey")
        public var filterKey: Amazon.SSM.CloudConnectorFilter.FilterKey?
        @Named("FilterValues")
        public var filterValues: [String]?

        public init(filterKey: Amazon.SSM.CloudConnectorFilter.FilterKey? = nil, filterValues: [String]? = nil) {
            self.filterKey = filterKey
            self.filterValues = filterValues
        }
    }
}

extension Amazon.SSM.CloudConnectorFilter.FilterKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SubscriptionId": .subscriptionId
            case "TenantId": .tenantId
            case "ProjectId": .projectId
            case "OrganizationId": .organizationId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subscriptionId: "SubscriptionId"
        case .tenantId: "TenantId"
        case .projectId: "ProjectId"
        case .organizationId: "OrganizationId"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.CloudConnectorFilter {
    public enum FilterKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscriptionId
        case tenantId
        case projectId
        case organizationId
        case other(String)
    }
}
