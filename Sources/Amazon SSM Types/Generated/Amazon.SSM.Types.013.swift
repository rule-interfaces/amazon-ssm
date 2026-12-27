import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsItemDataValue: Hashable, Sendable, JSON.Coded {
        @Named("Value")
        public var value: String?
        @Named("Type")
        public var type: Amazon.SSM.OpsItemDataValue.TypeValue?

        public init(value: String? = nil, type: Amazon.SSM.OpsItemDataValue.TypeValue? = nil) {
            self.value = value
            self.type = type
        }
    }
}

extension Amazon.SSM.OpsItemDataValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SearchableString": .searchableString
            case "String": .string
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .searchableString: "SearchableString"
        case .string: "String"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.OpsItemDataValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case searchableString
        case string
        case other(String)
    }
}
