import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstancePropertyStringFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String
        @Named("Values")
        public var values: [String]
        @Named("Operator")
        public var `operator`: Amazon.SSM.InstancePropertyStringFilter.Operator?

        public init(key: String, values: [String], operator: Amazon.SSM.InstancePropertyStringFilter.Operator? = nil) {
            self.key = key
            self.values = values
            self.`operator` = `operator`
        }
    }
}

extension Amazon.SSM.InstancePropertyStringFilter.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Equal": .equal
            case "NotEqual": .notEqual
            case "BeginWith": .beginWith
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
        case .beginWith: "BeginWith"
        case .lessThan: "LessThan"
        case .greaterThan: "GreaterThan"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.InstancePropertyStringFilter {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equal
        case notEqual
        case beginWith
        case lessThan
        case greaterThan
        case other(String)
    }
}
