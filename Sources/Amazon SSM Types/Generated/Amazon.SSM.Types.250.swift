import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionManagerOutputUrl: Hashable, Sendable, JSON.Coded {
        @Named("S3OutputUrl")
        public var s3OutputUrl: String?
        @Named("CloudWatchOutputUrl")
        public var cloudWatchOutputUrl: String?

        public init(s3OutputUrl: String? = nil, cloudWatchOutputUrl: String? = nil) {
            self.s3OutputUrl = s3OutputUrl
            self.cloudWatchOutputUrl = cloudWatchOutputUrl
        }
    }
}
