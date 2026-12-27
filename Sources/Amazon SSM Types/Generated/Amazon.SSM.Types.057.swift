import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParametersFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: Amazon.SSM.ParametersFilter.Key
        @Named("Values")
        public var values: [String]

        public init(key: Amazon.SSM.ParametersFilter.Key, values: [String]) {
            self.key = key
            self.values = values
        }
    }
}

extension Amazon.SSM.ParametersFilter.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Name": .name
            case "Type": .type
            case "KeyId": .keyId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .name: "Name"
        case .type: "Type"
        case .keyId: "KeyId"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.ParametersFilter {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case name
        case type
        case keyId
        case other(String)
    }
}
