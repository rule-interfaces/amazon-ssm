import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeAggregator: Hashable, Sendable, JSON.Coded {
        @Named("AggregatorType")
        public let aggregatorType: Amazon.SSM.NodeAggregator.AggregatorType
        @Named("TypeName")
        public let typeName: Amazon.SSM.NodeAggregator.TypeName
        @Named("AttributeName")
        public var attributeName: Amazon.SSM.NodeAggregator.AttributeName
        @Named("Aggregators")
        public var aggregators: [Amazon.SSM.NodeAggregator]?

        public init(attributeName: Amazon.SSM.NodeAggregator.AttributeName, aggregators: [Amazon.SSM.NodeAggregator]? = nil) {
            self.attributeName = attributeName
            self.aggregators = aggregators
            self.aggregatorType = .count
            self.typeName = .instance
        }

        private init(
            aggregatorType: Amazon.SSM.NodeAggregator.AggregatorType,
            typeName: Amazon.SSM.NodeAggregator.TypeName,
            attributeName: Amazon.SSM.NodeAggregator.AttributeName,
            aggregators: [Amazon.SSM.NodeAggregator]?
        ) {
            self.aggregatorType = aggregatorType
            self.typeName = typeName
            self.attributeName = attributeName
            self.aggregators = aggregators
        }
    }
}

extension Amazon.SSM.NodeAggregator.AggregatorType {
    public var description: String { rawValue }
}

extension Amazon.SSM.NodeAggregator.TypeName {
    public var description: String { rawValue }
}

extension Amazon.SSM.NodeAggregator.AttributeName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AgentVersion": .agentVersion
            case "PlatformName": .platformName
            case "PlatformType": .platformType
            case "PlatformVersion": .platformVersion
            case "Region": .region
            case "ResourceType": .resourceType
            case "SourceType": .sourceType
            case "AvailabilityZone": .availabilityZone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agentVersion: "AgentVersion"
        case .platformName: "PlatformName"
        case .platformType: "PlatformType"
        case .platformVersion: "PlatformVersion"
        case .region: "Region"
        case .resourceType: "ResourceType"
        case .sourceType: "SourceType"
        case .availabilityZone: "AvailabilityZone"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.NodeAggregator {
    public enum AggregatorType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case count = "Count"
    }
}

extension Amazon.SSM.NodeAggregator {
    public enum TypeName: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case instance = "Instance"
    }
}

extension Amazon.SSM.NodeAggregator {
    public enum AttributeName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agentVersion
        case platformName
        case platformType
        case platformVersion
        case region
        case resourceType
        case sourceType
        case availabilityZone
        case other(String)
    }
}
