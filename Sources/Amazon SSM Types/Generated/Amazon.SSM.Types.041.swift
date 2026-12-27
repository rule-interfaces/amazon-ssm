import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstancePatchStateFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String
        @Named("Values")
        public var values: [String]
        @Named("Type")
        public var type: Amazon.SSM.InstancePatchStateFilter.TypeValue

        public init(key: String, values: [String], type: Amazon.SSM.InstancePatchStateFilter.TypeValue) {
            self.key = key
            self.values = values
            self.type = type
        }
    }
}

extension Amazon.SSM.InstancePatchStateFilter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Equal": .equal
            case "NotEqual": .notEqual
            case "LessThan": .lessThan
            case "GreaterThan": .greaterThan
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equal: "Equal"
        case .notEqual: "NotEqual"
        case .lessThan: "LessThan"
        case .greaterThan: "GreaterThan"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.InstancePatchStateFilter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equal
        case notEqual
        case lessThan
        case greaterThan
        case other(String)
    }
}
