import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociationExecutionFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: Amazon.SSM.AssociationExecutionFilter.Key
        @Named("Value")
        public var value: String
        @Named("Type")
        public var type: Amazon.SSM.AssociationExecutionFilter.TypeValue

        public init(key: Amazon.SSM.AssociationExecutionFilter.Key, value: String, type: Amazon.SSM.AssociationExecutionFilter.TypeValue) {
            self.key = key
            self.value = value
            self.type = type
        }
    }
}

extension Amazon.SSM.AssociationExecutionFilter.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ExecutionId": .executionId
            case "Status": .status
            case "CreatedTime": .createdTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .executionId: "ExecutionId"
        case .status: "Status"
        case .createdTime: "CreatedTime"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.AssociationExecutionFilter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EQUAL": .equal
            case "LESS_THAN": .lessThan
            case "GREATER_THAN": .greaterThan
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equal: "EQUAL"
        case .lessThan: "LESS_THAN"
        case .greaterThan: "GREATER_THAN"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.AssociationExecutionFilter {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case executionId
        case status
        case createdTime
        case other(String)
    }
}

extension Amazon.SSM.AssociationExecutionFilter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equal
        case lessThan
        case greaterThan
        case other(String)
    }
}
