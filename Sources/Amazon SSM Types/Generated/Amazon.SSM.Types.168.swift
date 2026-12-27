import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Activation: Hashable, Sendable, JSON.Coded {
        @Named("ActivationId")
        public var activationId: String?
        @Named("Description")
        public var description: String?
        @Named("DefaultInstanceName")
        public var defaultInstanceName: String?
        @Named("IamRole")
        public var iamRole: String?
        @Named("RegistrationLimit")
        public var registrationLimit: Int32?
        @Named("RegistrationsCount")
        public var registrationsCount: Int32?
        @Named("ExpirationDate")
        public var expirationDate: Double?
        @Named("Expired")
        public var expired: Bool?
        @Named("CreatedDate")
        public var createdDate: Double?
        @Named("Tags")
        public var tags: [Amazon.SSM.Tag]?

        public init(
            activationId: String? = nil,
            description: String? = nil,
            defaultInstanceName: String? = nil,
            iamRole: String? = nil,
            registrationLimit: Int32? = nil,
            registrationsCount: Int32? = nil,
            expirationDate: Double? = nil,
            expired: Bool? = nil,
            createdDate: Double? = nil,
            tags: [Amazon.SSM.Tag]? = nil
        ) {
            self.activationId = activationId
            self.description = description
            self.defaultInstanceName = defaultInstanceName
            self.iamRole = iamRole
            self.registrationLimit = registrationLimit
            self.registrationsCount = registrationsCount
            self.expirationDate = expirationDate
            self.expired = expired
            self.createdDate = createdDate
            self.tags = tags
        }
    }
}
