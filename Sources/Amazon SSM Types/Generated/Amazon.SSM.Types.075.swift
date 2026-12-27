import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String
        @Named("Values")
        public var values: [String]
        @Named("Type")
        public var type: Amazon.SSM.InventoryFilter.TypeValue?

        public init(key: String, values: [String], type: Amazon.SSM.InventoryFilter.TypeValue? = nil) {
            self.key = key
            self.values = values
            self.type = type
        }
    }
}

extension Amazon.SSM.InventoryFilter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Equal": .equal
            case "NotEqual": .notEqual
            case "BeginWith": .beginWith
            case "LessThan": .lessThan
            case "GreaterThan": .greaterThan
            case "Exists": .exists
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
        case .exists: "Exists"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.InventoryFilter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equal
        case notEqual
        case beginWith
        case lessThan
        case greaterThan
        case exists
        case other(String)
    }
}
