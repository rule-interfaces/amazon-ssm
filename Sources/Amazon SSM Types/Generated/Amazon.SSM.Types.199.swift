public import JSON

extension Amazon.SSM {
    public enum ExecutionPreview: Hashable, Sendable, JSON.Coded {
        indirect case automation(Amazon.SSM.AutomationExecutionPreview)
        case other(JSON)
    }
}

extension Amazon.SSM.ExecutionPreview {
    public static var coder: Amazon.SSM.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.SSM.has(json, ["Automation"]) { return .automation(try Amazon.SSM.AutomationExecutionPreview.coder.parse(json: json["Automation"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .automation(let value): .object([("Automation", try Amazon.SSM.AutomationExecutionPreview.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}
