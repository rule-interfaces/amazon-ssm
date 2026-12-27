public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociationFilter: Hashable, Sendable, JSON.Coded {
        public var key: Amazon.SSM.AssociationFilter.Key
        public var value: String

        public init(key: Amazon.SSM.AssociationFilter.Key, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension Amazon.SSM.AssociationFilter.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "InstanceId": .instanceId
            case "Name": .name
            case "AssociationId": .associationId
            case "AssociationStatusName": .associationStatusName
            case "LastExecutedBefore": .lastExecutedBefore
            case "LastExecutedAfter": .lastExecutedAfter
            case "AssociationName": .associationName
            case "ResourceGroupName": .resourceGroupName
            case "CloudConnectorId": .cloudConnectorId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instanceId: "InstanceId"
        case .name: "Name"
        case .associationId: "AssociationId"
        case .associationStatusName: "AssociationStatusName"
        case .lastExecutedBefore: "LastExecutedBefore"
        case .lastExecutedAfter: "LastExecutedAfter"
        case .associationName: "AssociationName"
        case .resourceGroupName: "ResourceGroupName"
        case .cloudConnectorId: "CloudConnectorId"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.AssociationFilter {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instanceId
        case name
        case associationId
        case associationStatusName
        case lastExecutedBefore
        case lastExecutedAfter
        case associationName
        case resourceGroupName
        case cloudConnectorId
        case other(String)
    }
}
