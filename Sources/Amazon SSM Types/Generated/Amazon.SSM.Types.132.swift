import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoggingInfo: Hashable, Sendable, JSON.Coded {
        @Named("S3BucketName")
        public var s3BucketName: String
        @Named("S3Region")
        public var s3Region: String
        @Named("S3KeyPrefix")
        public var s3KeyPrefix: String?

        public init(s3BucketName: String, s3Region: String, s3KeyPrefix: String? = nil) {
            self.s3BucketName = s3BucketName
            self.s3Region = s3Region
            self.s3KeyPrefix = s3KeyPrefix
        }
    }
}
