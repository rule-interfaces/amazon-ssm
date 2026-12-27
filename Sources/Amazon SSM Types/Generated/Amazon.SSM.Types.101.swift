import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCommandInvocationsResult: Hashable, Sendable, JSON.Coded {
        @Named("CommandInvocations")
        public var commandInvocations: [Amazon.SSM.CommandInvocation]?
        @Named("NextToken")
        public var nextToken: String?

        public init(commandInvocations: [Amazon.SSM.CommandInvocation]? = nil, nextToken: String? = nil) {
            self.commandInvocations = commandInvocations
            self.nextToken = nextToken
        }
    }
}
