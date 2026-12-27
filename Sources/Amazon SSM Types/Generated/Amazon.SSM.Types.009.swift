public import JSON

extension Amazon.SSM {
    public enum CloudConnectorConfiguration: Hashable, Sendable, JSON.Coded {
        indirect case azureConfiguration(Amazon.SSM.AzureConfiguration)
        indirect case gcpConfiguration(Amazon.SSM.GcpConfiguration)
        case other(JSON)
    }
}

extension Amazon.SSM.CloudConnectorConfiguration {
    public static var coder: Amazon.SSM.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.SSM.has(json, ["AzureConfiguration"]) { return .azureConfiguration(try Amazon.SSM.AzureConfiguration.coder.parse(json: json["AzureConfiguration"])) }
                if Amazon.SSM.has(json, ["GcpConfiguration"]) { return .gcpConfiguration(try Amazon.SSM.GcpConfiguration.coder.parse(json: json["GcpConfiguration"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .azureConfiguration(let value): .object([("AzureConfiguration", try Amazon.SSM.AzureConfiguration.coder.json(value))])
                case .gcpConfiguration(let value): .object([("GcpConfiguration", try Amazon.SSM.GcpConfiguration.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}
