public import JSON

extension Amazon.SSM {
    public enum ConfigurationTargets: Hashable, Sendable, JSON.Coded {
        indirect case subscriptions([Amazon.SSM.AzureSubscription])
        case other(JSON)
    }
}

extension Amazon.SSM.ConfigurationTargets {
    public static var coder: Amazon.SSM.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.SSM.has(json, ["Subscriptions"]) { return .subscriptions(try JSON.Array(Amazon.SSM.AzureSubscription.coder).parse(json: json["Subscriptions"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .subscriptions(let value): .object([("Subscriptions", try JSON.Array(Amazon.SSM.AzureSubscription.coder).json(value))])
                case .other(let value): value
                }
            }
        )
    }
}
