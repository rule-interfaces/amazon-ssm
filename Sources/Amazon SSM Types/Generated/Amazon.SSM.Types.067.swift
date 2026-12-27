import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCloudConnectorResult: Hashable, Sendable, JSON.Coded {
        @Named("CloudConnectorArn")
        public var cloudConnectorArn: String?
        @Named("DisplayName")
        public var displayName: String?
        @Named("Description")
        public var description: String?
        @Named("RoleArn")
        public var roleArn: String?
        @Named("Configuration")
        public var configuration: Amazon.SSM.CloudConnectorConfiguration?
        @Named("ConfigConnectorArn")
        public var configConnectorArn: String?
        @Named("CreatedAt")
        public var createdAt: Double?
        @Named("UpdatedAt")
        public var updatedAt: Double?

        public init(
            cloudConnectorArn: String? = nil,
            displayName: String? = nil,
            description: String? = nil,
            roleArn: String? = nil,
            configuration: Amazon.SSM.CloudConnectorConfiguration? = nil,
            configConnectorArn: String? = nil,
            createdAt: Double? = nil,
            updatedAt: Double? = nil
        ) {
            self.cloudConnectorArn = cloudConnectorArn
            self.displayName = displayName
            self.description = description
            self.roleArn = roleArn
            self.configuration = configuration
            self.configConnectorArn = configConnectorArn
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
