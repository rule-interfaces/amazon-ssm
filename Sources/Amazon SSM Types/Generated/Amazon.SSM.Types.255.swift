import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryItemAttribute: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("DataType")
        public var dataType: Amazon.SSM.InventoryItemAttribute.DataType

        public init(name: String, dataType: Amazon.SSM.InventoryItemAttribute.DataType) {
            self.name = name
            self.dataType = dataType
        }
    }
}

extension Amazon.SSM.InventoryItemAttribute.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "number": .number
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .number: "number"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.InventoryItemAttribute {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case other(String)
    }
}
