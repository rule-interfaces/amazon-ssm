import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsItemNotification: Hashable, Sendable, JSON.Coded {
        @Named("Arn")
        public var arn: String?

        public init(arn: String? = nil) {
            self.arn = arn
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelatedOpsItem: Hashable, Sendable, JSON.Coded {
        @Named("OpsItemId")
        public var opsItemId: String

        public init(opsItemId: String) {
            self.opsItemId = opsItemId
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOpsItemResponse: Hashable, Sendable, JSON.Coded {
        @Named("OpsItemId")
        public var opsItemId: String?
        @Named("OpsItemArn")
        public var opsItemArn: String?

        public init(opsItemId: String? = nil, opsItemArn: String? = nil) {
            self.opsItemId = opsItemId
            self.opsItemArn = opsItemArn
        }
    }
}
