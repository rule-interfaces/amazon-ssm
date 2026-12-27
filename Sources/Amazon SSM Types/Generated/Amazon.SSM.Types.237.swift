import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentParameter: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Type")
        public var type: Amazon.SSM.DocumentParameter.TypeValue?
        @Named("Description")
        public var description: String?
        @Named("DefaultValue")
        public var defaultValue: String?

        public init(name: String? = nil, type: Amazon.SSM.DocumentParameter.TypeValue? = nil, description: String? = nil, defaultValue: String? = nil) {
            self.name = name
            self.type = type
            self.description = description
            self.defaultValue = defaultValue
        }
    }
}

extension Amazon.SSM.DocumentParameter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "String": .string
            case "StringList": .stringList
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "String"
        case .stringList: "StringList"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.DocumentParameter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case stringList
        case other(String)
    }
}
