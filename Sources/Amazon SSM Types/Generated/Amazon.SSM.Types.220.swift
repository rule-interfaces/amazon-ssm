import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Node: Hashable, Sendable, JSON.Coded {
        @Named("CaptureTime")
        public var captureTime: Double?
        @Named("Id")
        public var id: String?
        @Named("Owner")
        public var owner: Amazon.SSM.NodeOwnerInfo?
        @Named("Region")
        public var region: String?
        @Named("NodeType")
        public var nodeType: Amazon.SSM.NodeType?

        public init(captureTime: Double? = nil, id: String? = nil, owner: Amazon.SSM.NodeOwnerInfo? = nil, region: String? = nil, nodeType: Amazon.SSM.NodeType? = nil) {
            self.captureTime = captureTime
            self.id = id
            self.owner = owner
            self.region = region
            self.nodeType = nodeType
        }
    }
}
