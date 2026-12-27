import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct S3OutputLocation: Hashable, Sendable, JSON.Coded {
        @Named("OutputS3Region")
        public var outputS3Region: String?
        @Named("OutputS3BucketName")
        public var outputS3BucketName: String?
        @Named("OutputS3KeyPrefix")
        public var outputS3KeyPrefix: String?

        public init(outputS3Region: String? = nil, outputS3BucketName: String? = nil, outputS3KeyPrefix: String? = nil) {
            self.outputS3Region = outputS3Region
            self.outputS3BucketName = outputS3BucketName
            self.outputS3KeyPrefix = outputS3KeyPrefix
        }
    }
}
