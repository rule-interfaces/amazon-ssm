public import JSON

extension Amazon.SSM {
    public enum NodeType: Hashable, Sendable, JSON.Coded {
        indirect case instance(Amazon.SSM.InstanceInfo)
        case other(JSON)
    }
}

extension Amazon.SSM.NodeType {
    public static var coder: Amazon.SSM.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.SSM.has(json, ["Instance"]) { return .instance(try Amazon.SSM.InstanceInfo.coder.parse(json: json["Instance"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .instance(let value): .object([("Instance", try Amazon.SSM.InstanceInfo.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}
