import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociationExecutionTargetsFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: Amazon.SSM.AssociationExecutionTargetsFilter.Key
        @Named("Value")
        public var value: String

        public init(key: Amazon.SSM.AssociationExecutionTargetsFilter.Key, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension Amazon.SSM.AssociationExecutionTargetsFilter.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Status": .status
            case "ResourceId": .resourceId
            case "ResourceType": .resourceType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .status: "Status"
        case .resourceId: "ResourceId"
        case .resourceType: "ResourceType"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.AssociationExecutionTargetsFilter {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case status
        case resourceId
        case resourceType
        case other(String)
    }
}
