extension Amazon.SSM.Failure {
    @frozen public struct Reason: Hashable, Sendable {
        public let code: String
        public let message: String?
        public let request: String?

        public init(code: String, message: String? = nil, request: String? = nil) {
            self.code = code
            self.message = message
            self.request = request
        }
    }
}
