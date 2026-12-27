import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParameterMetadata: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("ARN")
        public var arn: String?
        @Named("Type")
        public var type: Amazon.SSM.ParameterMetadata.TypeValue?
        @Named("KeyId")
        public var keyId: String?
        @Named("LastModifiedDate")
        public var lastModifiedDate: Double?
        @Named("LastModifiedUser")
        public var lastModifiedUser: String?
        @Named("Description")
        public var description: String?
        @Named("AllowedPattern")
        public var allowedPattern: String?
        @Named("Version")
        public var version: Int64?
        @Named("Tier")
        public var tier: Amazon.SSM.ParameterMetadata.Tier?
        @Named("Policies")
        public var policies: [Amazon.SSM.ParameterInlinePolicy]?
        @Named("DataType")
        public var dataType: String?

        public init(
            name: String? = nil,
            arn: String? = nil,
            type: Amazon.SSM.ParameterMetadata.TypeValue? = nil,
            keyId: String? = nil,
            lastModifiedDate: Double? = nil,
            lastModifiedUser: String? = nil,
            description: String? = nil,
            allowedPattern: String? = nil,
            version: Int64? = nil,
            tier: Amazon.SSM.ParameterMetadata.Tier? = nil,
            policies: [Amazon.SSM.ParameterInlinePolicy]? = nil,
            dataType: String? = nil
        ) {
            self.name = name
            self.arn = arn
            self.type = type
            self.keyId = keyId
            self.lastModifiedDate = lastModifiedDate
            self.lastModifiedUser = lastModifiedUser
            self.description = description
            self.allowedPattern = allowedPattern
            self.version = version
            self.tier = tier
            self.policies = policies
            self.dataType = dataType
        }
    }
}

extension Amazon.SSM.ParameterMetadata.TypeValue {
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

extension Amazon.SSM.ParameterMetadata.Tier {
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

extension Amazon.SSM.ParameterMetadata {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case stringList
        case secureString
        case other(String)
    }
}

extension Amazon.SSM.ParameterMetadata {
    public enum Tier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case advanced
        case intelligentTiering
        case other(String)
    }
}
