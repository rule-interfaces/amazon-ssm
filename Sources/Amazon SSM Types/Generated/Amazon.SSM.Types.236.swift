public import JSON

extension Amazon.SSM {
    public enum GcpConfigurationTargets: Hashable, Sendable, JSON.Coded {
        indirect case projects([Amazon.SSM.GcpProject])
        case other(JSON)
    }
}

extension Amazon.SSM.GcpConfigurationTargets {
    public static var coder: Amazon.SSM.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.SSM.has(json, ["Projects"]) { return .projects(try JSON.Array(Amazon.SSM.GcpProject.coder).parse(json: json["Projects"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .projects(let value): .object([("Projects", try JSON.Array(Amazon.SSM.GcpProject.coder).json(value))])
                case .other(let value): value
                }
            }
        )
    }
}
