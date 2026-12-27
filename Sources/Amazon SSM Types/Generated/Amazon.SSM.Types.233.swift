import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationFinding: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Amazon.SSM.ValidationFinding.TypeValue?
        @Named("Code")
        public var code: Amazon.SSM.ValidationFinding.Code?
        @Named("Message")
        public var message: String?
        @Named("ProviderMessage")
        public var providerMessage: String?
        @Named("Scope")
        public var scope: Amazon.SSM.ValidationFindingScope?

        public init(
            type: Amazon.SSM.ValidationFinding.TypeValue? = nil,
            code: Amazon.SSM.ValidationFinding.Code? = nil,
            message: String? = nil,
            providerMessage: String? = nil,
            scope: Amazon.SSM.ValidationFindingScope? = nil
        ) {
            self.type = type
            self.code = code
            self.message = message
            self.providerMessage = providerMessage
            self.scope = scope
        }
    }
}

extension Amazon.SSM.ValidationFinding.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INFO": .info
            case "WARN": .warn
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "INFO"
        case .warn: "WARN"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.ValidationFinding.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TargetInaccessible": .targetInaccessible
            case "TargetUnusable": .targetUnusable
            case "TargetMissingPermissions": .targetMissingPermissions
            case "TargetApiDisabled": .targetApiDisabled
            case "TargetStateWarning": .targetStateWarning
            case "AwsRoleAssumptionFailed": .awsRoleAssumptionFailed
            case "WebIdentityTokenFailed": .webIdentityTokenFailed
            case "OutboundWebIdentityFederationDisabled": .outboundWebIdentityFederationDisabled
            case "ProviderCredentialCreationFailed": .providerCredentialCreationFailed
            case "TenantSummary": .tenantSummary
            case "SubscriptionAccessible": .subscriptionAccessible
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .targetInaccessible: "TargetInaccessible"
        case .targetUnusable: "TargetUnusable"
        case .targetMissingPermissions: "TargetMissingPermissions"
        case .targetApiDisabled: "TargetApiDisabled"
        case .targetStateWarning: "TargetStateWarning"
        case .awsRoleAssumptionFailed: "AwsRoleAssumptionFailed"
        case .webIdentityTokenFailed: "WebIdentityTokenFailed"
        case .outboundWebIdentityFederationDisabled: "OutboundWebIdentityFederationDisabled"
        case .providerCredentialCreationFailed: "ProviderCredentialCreationFailed"
        case .tenantSummary: "TenantSummary"
        case .subscriptionAccessible: "SubscriptionAccessible"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.ValidationFinding {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case warn
        case error
        case other(String)
    }
}

extension Amazon.SSM.ValidationFinding {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case targetInaccessible
        case targetUnusable
        case targetMissingPermissions
        case targetApiDisabled
        case targetStateWarning
        case awsRoleAssumptionFailed
        case webIdentityTokenFailed
        case outboundWebIdentityFederationDisabled
        case providerCredentialCreationFailed
        case tenantSummary
        case subscriptionAccessible
        case other(String)
    }
}
