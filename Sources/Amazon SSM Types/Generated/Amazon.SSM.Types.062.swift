public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionFilter: Hashable, Sendable, JSON.Coded {
        public var key: Amazon.SSM.SessionFilter.Key
        public var value: String

        public init(key: Amazon.SSM.SessionFilter.Key, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension Amazon.SSM.SessionFilter.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "InvokedAfter": .invokedAfter
            case "InvokedBefore": .invokedBefore
            case "Target": .target
            case "Owner": .owner
            case "Status": .status
            case "SessionId": .sessionId
            case "AccessType": .accessType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invokedAfter: "InvokedAfter"
        case .invokedBefore: "InvokedBefore"
        case .target: "Target"
        case .owner: "Owner"
        case .status: "Status"
        case .sessionId: "SessionId"
        case .accessType: "AccessType"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.SessionFilter {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invokedAfter
        case invokedBefore
        case target
        case owner
        case status
        case sessionId
        case accessType
        case other(String)
    }
}
