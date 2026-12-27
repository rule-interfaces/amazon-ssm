public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentFilter: Hashable, Sendable, JSON.Coded {
        public var key: Amazon.SSM.DocumentFilter.Key
        public var value: String

        public init(key: Amazon.SSM.DocumentFilter.Key, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension Amazon.SSM.DocumentFilter.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Name": .name
            case "Owner": .owner
            case "PlatformTypes": .platformTypes
            case "DocumentType": .documentType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .name: "Name"
        case .owner: "Owner"
        case .platformTypes: "PlatformTypes"
        case .documentType: "DocumentType"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.DocumentFilter {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case name
        case owner
        case platformTypes
        case documentType
        case other(String)
    }
}
