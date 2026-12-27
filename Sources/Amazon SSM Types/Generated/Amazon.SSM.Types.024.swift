import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeActivationsFilter: Hashable, Sendable, JSON.Coded {
        @Named("FilterKey")
        public var filterKey: Amazon.SSM.DescribeActivationsFilter.FilterKey?
        @Named("FilterValues")
        public var filterValues: [String]?

        public init(filterKey: Amazon.SSM.DescribeActivationsFilter.FilterKey? = nil, filterValues: [String]? = nil) {
            self.filterKey = filterKey
            self.filterValues = filterValues
        }
    }
}

extension Amazon.SSM.DescribeActivationsFilter.FilterKey {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ActivationIds": .activationIds
            case "DefaultInstanceName": .defaultInstanceName
            case "IamRole": .iamRole
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activationIds: "ActivationIds"
        case .defaultInstanceName: "DefaultInstanceName"
        case .iamRole: "IamRole"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.DescribeActivationsFilter {
    public enum FilterKey: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activationIds
        case defaultInstanceName
        case iamRole
        case other(String)
    }
}
