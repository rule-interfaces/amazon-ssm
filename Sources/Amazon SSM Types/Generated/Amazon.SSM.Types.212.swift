import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudConnectorSummary: Hashable, Sendable, JSON.Coded {
        @Named("CloudConnectorId")
        public var cloudConnectorId: String?
        @Named("DisplayName")
        public var displayName: String?
        @Named("Description")
        public var description: String?
        @Named("RoleArn")
        public var roleArn: String?
        @Named("CreatedAt")
        public var createdAt: Double?
        @Named("UpdatedAt")
        public var updatedAt: Double?
        @Named("Provider")
        public var provider: Amazon.SSM.CloudConnectorSummary.Provider?
        @Named("ConfigConnectorArn")
        public var configConnectorArn: String?

        public init(
            cloudConnectorId: String? = nil,
            displayName: String? = nil,
            description: String? = nil,
            roleArn: String? = nil,
            createdAt: Double? = nil,
            updatedAt: Double? = nil,
            provider: Amazon.SSM.CloudConnectorSummary.Provider? = nil,
            configConnectorArn: String? = nil
        ) {
            self.cloudConnectorId = cloudConnectorId
            self.displayName = displayName
            self.description = description
            self.roleArn = roleArn
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.provider = provider
            self.configConnectorArn = configConnectorArn
        }
    }
}

extension Amazon.SSM.CloudConnectorSummary.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Azure": .azure
            case "GCP": .gcp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .azure: "Azure"
        case .gcp: "GCP"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.CloudConnectorSummary {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case azure
        case gcp
        case other(String)
    }
}
