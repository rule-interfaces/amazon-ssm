import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParameterHistory: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("Type")
        public var type: Amazon.SSM.ParameterHistory.TypeValue?
        @Named("KeyId")
        public var keyId: String?
        @Named("LastModifiedDate")
        public var lastModifiedDate: Double?
        @Named("LastModifiedUser")
        public var lastModifiedUser: String?
        @Named("Description")
        public var description: String?
        @Named("Value")
        public var value: String?
        @Named("AllowedPattern")
        public var allowedPattern: String?
        @Named("Version")
        public var version: Int64?
        @Named("Labels")
        public var labels: [String]?
        @Named("Tier")
        public var tier: Amazon.SSM.ParameterHistory.Tier?
        @Named("Policies")
        public var policies: [Amazon.SSM.ParameterInlinePolicy]?
        @Named("DataType")
        public var dataType: String?

        public init(
            name: String? = nil,
            type: Amazon.SSM.ParameterHistory.TypeValue? = nil,
            keyId: String? = nil,
            lastModifiedDate: Double? = nil,
            lastModifiedUser: String? = nil,
            description: String? = nil,
            value: String? = nil,
            allowedPattern: String? = nil,
            version: Int64? = nil,
            labels: [String]? = nil,
            tier: Amazon.SSM.ParameterHistory.Tier? = nil,
            policies: [Amazon.SSM.ParameterInlinePolicy]? = nil,
            dataType: String? = nil
        ) {
            self.name = name
            self.type = type
            self.keyId = keyId
            self.lastModifiedDate = lastModifiedDate
            self.lastModifiedUser = lastModifiedUser
            self.description = description
            self.value = value
            self.allowedPattern = allowedPattern
            self.version = version
            self.labels = labels
            self.tier = tier
            self.policies = policies
            self.dataType = dataType
        }
    }
}

extension Amazon.SSM.ParameterHistory.TypeValue {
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

extension Amazon.SSM.ParameterHistory.Tier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Standard": .standard
            case "Advanced": .advanced
            case "Intelligent-Tiering": .intelligentTiering
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "Standard"
        case .advanced: "Advanced"
        case .intelligentTiering: "Intelligent-Tiering"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.ParameterHistory {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case stringList
        case secureString
        case other(String)
    }
}

extension Amazon.SSM.ParameterHistory {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case advanced
        case intelligentTiering
        case other(String)
    }
}

extension Amazon.SSM.ParameterHistory: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "type": type as Any,
                "keyId": keyId as Any,
                "lastModifiedDate": lastModifiedDate as Any,
                "lastModifiedUser": lastModifiedUser as Any,
                "description": description as Any,
                "value": value.map { _ in "hidden" } as Any,
                "allowedPattern": allowedPattern as Any,
                "version": version as Any,
                "labels": labels as Any,
                "tier": tier as Any,
                "policies": policies as Any,
                "dataType": dataType as Any,
            ],
            displayStyle: .struct
        )
    }
}
