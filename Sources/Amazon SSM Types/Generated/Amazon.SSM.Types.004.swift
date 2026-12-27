import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceAssociationOutputLocation: Hashable, Sendable, JSON.Coded {
        @Named("S3Location")
        public var s3Location: Amazon.SSM.S3OutputLocation?

        public init(s3Location: Amazon.SSM.S3OutputLocation? = nil) {
            self.s3Location = s3Location
        }
    }
}
