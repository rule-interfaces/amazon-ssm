import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceAssociationOutputUrl: Hashable, Sendable, JSON.Coded {
        @Named("S3OutputUrl")
        public var s3OutputUrl: Amazon.SSM.S3OutputUrl?

        public init(s3OutputUrl: Amazon.SSM.S3OutputUrl? = nil) {
            self.s3OutputUrl = s3OutputUrl
        }
    }
}
