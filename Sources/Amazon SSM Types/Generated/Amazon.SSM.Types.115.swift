import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsItemEventFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public let key: Amazon.SSM.OpsItemEventFilter.Key
        @Named("Values")
        public var values: [String]
        @Named("Operator")
        public let `operator`: Amazon.SSM.OpsItemEventFilter.Operator

        public init(values: [String]) {
            self.values = values
            self.key = .opsItemId
            self.`operator` = .equal
        }

        private init(key: Amazon.SSM.OpsItemEventFilter.Key, values: [String], operator: Amazon.SSM.OpsItemEventFilter.Operator) {
            self.key = key
            self.values = values
            self.`operator` = `operator`
        }
    }
}

extension Amazon.SSM.OpsItemEventFilter.Key {
    public var description: String { rawValue }
}

extension Amazon.SSM.OpsItemEventFilter.Operator {
    public var description: String { rawValue }
}

extension Amazon.SSM.OpsItemEventFilter {
    public enum Key: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case opsItemId = "OpsItemId"
    }
}

extension Amazon.SSM.OpsItemEventFilter {
    public enum Operator: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case equal = "Equal"
    }
}
