import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsEntityItem: Hashable, Sendable, JSON.Coded {
        @Named("CaptureTime")
        public var captureTime: String?
        @Named("Content")
        public var content: [[String: String]]?

        public init(captureTime: String? = nil, content: [[String: String]]? = nil) {
            self.captureTime = captureTime
            self.content = content
        }
    }
}
