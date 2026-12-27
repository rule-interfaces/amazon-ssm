import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWatchOutputConfig: Hashable, Sendable, JSON.Coded {
        @Named("CloudWatchLogGroupName")
        public var cloudWatchLogGroupName: String?
        @Named("CloudWatchOutputEnabled")
        public var cloudWatchOutputEnabled: Bool?

        public init(cloudWatchLogGroupName: String? = nil, cloudWatchOutputEnabled: Bool? = nil) {
            self.cloudWatchLogGroupName = cloudWatchLogGroupName
            self.cloudWatchOutputEnabled = cloudWatchOutputEnabled
        }
    }
}
