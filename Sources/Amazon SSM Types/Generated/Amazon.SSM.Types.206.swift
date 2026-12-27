import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameter: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Type")
        public var type: Amazon.SSM.Parameter.TypeValue?
        @Named("Value")
        public var value: String?
        @Named("Version")
        public var version: Int64?
        @Named("Selector")
        public var selector: String?
        @Named("SourceResult")
        public var sourceResult: String?
        @Named("LastModifiedDate")
        public var lastModifiedDate: Double?
        @Named("ARN")
        public var arn: String?
        @Named("DataType")
        public var dataType: String?

        public init(
            name: String? = nil,
            type: Amazon.SSM.Parameter.TypeValue? = nil,
            value: String? = nil,
            version: Int64? = nil,
            selector: String? = nil,
            sourceResult: String? = nil,
            lastModifiedDate: Double? = nil,
            arn: String? = nil,
            dataType: String? = nil
        ) {
            self.name = name
            self.type = type
            self.value = value
            self.version = version
            self.selector = selector
            self.sourceResult = sourceResult
            self.lastModifiedDate = lastModifiedDate
            self.arn = arn
            self.dataType = dataType
        }
    }
}

extension Amazon.SSM.Parameter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "String": .string
            case "StringList": .stringList
            case "SecureString": .secureString
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "String"
        case .stringList: "StringList"
        case .secureString: "SecureString"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.Parameter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case stringList
        case secureString
        case other(String)
    }
}

extension Amazon.SSM.Parameter: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "type": type as Any,
                "value": value.map { _ in "hidden" } as Any,
                "version": version as Any,
                "selector": selector as Any,
                "sourceResult": sourceResult as Any,
                "lastModifiedDate": lastModifiedDate as Any,
                "arn": arn as Any,
                "dataType": dataType as Any,
            ],
            displayStyle: .struct
        )
    }
}
