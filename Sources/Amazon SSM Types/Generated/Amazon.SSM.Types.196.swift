import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credentials: Hashable, Sendable, JSON.Coded {
        @Named("AccessKeyId")
        public var accessKeyId: String
        @Named("SecretAccessKey")
        public var secretAccessKey: String
        @Named("SessionToken")
        public var sessionToken: String
        @Named("ExpirationTime")
        public var expirationTime: Double

        public init(accessKeyId: String, secretAccessKey: String, sessionToken: String, expirationTime: Double) {
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
            self.sessionToken = sessionToken
            self.expirationTime = expirationTime
        }
    }
}

extension Amazon.SSM.Credentials: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessKeyId": accessKeyId as Any,
                "secretAccessKey": "hidden",
                "sessionToken": "hidden",
                "expirationTime": expirationTime as Any,
            ],
            displayStyle: .struct
        )
    }
}
