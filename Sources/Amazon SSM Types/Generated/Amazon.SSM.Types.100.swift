public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommandFilter: Hashable, Sendable, JSON.Coded {
        public var key: Amazon.SSM.CommandFilter.Key
        public var value: String

        public init(key: Amazon.SSM.CommandFilter.Key, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension Amazon.SSM.CommandFilter.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "InvokedAfter": .invokedAfter
            case "InvokedBefore": .invokedBefore
            case "Status": .status
            case "ExecutionStage": .executionStage
            case "DocumentName": .documentName
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invokedAfter: "InvokedAfter"
        case .invokedBefore: "InvokedBefore"
        case .status: "Status"
        case .executionStage: "ExecutionStage"
        case .documentName: "DocumentName"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.CommandFilter {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invokedAfter
        case invokedBefore
        case status
        case executionStage
        case documentName
        case other(String)
    }
}
