import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListNodesResult: Hashable, Sendable, JSON.Coded {
        @Named("Nodes")
        public var nodes: [Amazon.SSM.Node]?
        @Named("NextToken")
        public var nextToken: String?

        public init(nodes: [Amazon.SSM.Node]? = nil, nextToken: String? = nil) {
            self.nodes = nodes
            self.nextToken = nextToken
        }
    }
}
