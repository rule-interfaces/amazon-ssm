import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComplianceStringFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String?
        @Named("Values")
        public var values: [String]?
        @Named("Type")
        public var type: Amazon.SSM.ComplianceStringFilter.TypeValue?

        public init(key: String? = nil, values: [String]? = nil, type: Amazon.SSM.ComplianceStringFilter.TypeValue? = nil) {
            self.key = key
            self.values = values
            self.type = type
        }
    }
}

extension Amazon.SSM.ComplianceStringFilter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EQUAL": .equal
            case "NOT_EQUAL": .notEqual
            case "BEGIN_WITH": .beginWith
            case "LESS_THAN": .lessThan
            case "GREATER_THAN": .greaterThan
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equal: "EQUAL"
        case .notEqual: "NOT_EQUAL"
        case .beginWith: "BEGIN_WITH"
        case .lessThan: "LESS_THAN"
        case .greaterThan: "GREATER_THAN"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.ComplianceStringFilter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equal
        case notEqual
        case beginWith
        case lessThan
        case greaterThan
        case other(String)
    }
}
