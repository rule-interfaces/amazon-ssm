import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsItemRelatedItemsFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: Amazon.SSM.OpsItemRelatedItemsFilter.Key
        @Named("Values")
        public var values: [String]
        @Named("Operator")
        public let `operator`: Amazon.SSM.OpsItemRelatedItemsFilter.Operator

        public init(key: Amazon.SSM.OpsItemRelatedItemsFilter.Key, values: [String]) {
            self.key = key
            self.values = values
            self.`operator` = .equal
        }

        private init(key: Amazon.SSM.OpsItemRelatedItemsFilter.Key, values: [String], operator: Amazon.SSM.OpsItemRelatedItemsFilter.Operator) {
            self.key = key
            self.values = values
            self.`operator` = `operator`
        }
    }
}

extension Amazon.SSM.OpsItemRelatedItemsFilter.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ResourceType": .resourceType
            case "AssociationId": .associationId
            case "ResourceUri": .resourceUri
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .resourceType: "ResourceType"
        case .associationId: "AssociationId"
        case .resourceUri: "ResourceUri"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.OpsItemRelatedItemsFilter.Operator {
    public var description: String { rawValue }
}

extension Amazon.SSM.OpsItemRelatedItemsFilter {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case resourceType
        case associationId
        case resourceUri
        case other(String)
    }
}

extension Amazon.SSM.OpsItemRelatedItemsFilter {
    public enum Operator: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case equal = "Equal"
    }
}
