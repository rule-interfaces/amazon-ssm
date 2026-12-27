import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCommandsResult: Hashable, Sendable, JSON.Coded {
        @Named("Commands")
        public var commands: [Amazon.SSM.Command]?
        @Named("NextToken")
        public var nextToken: String?

        public init(commands: [Amazon.SSM.Command]? = nil, nextToken: String? = nil) {
            self.commands = commands
            self.nextToken = nextToken
        }
    }
}
