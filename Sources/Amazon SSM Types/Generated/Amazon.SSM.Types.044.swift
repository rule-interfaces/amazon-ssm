import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstancePropertyFilter: Hashable, Sendable, JSON.Coded {
        public var key: Amazon.SSM.InstancePropertyFilter.Key
        @Named("valueSet")
        public var valueSet: [String]

        public init(key: Amazon.SSM.InstancePropertyFilter.Key, valueSet: [String]) {
            self.key = key
            self.valueSet = valueSet
        }
    }
}

extension Amazon.SSM.InstancePropertyFilter.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "InstanceIds": .instanceIds
            case "AgentVersion": .agentVersion
            case "PingStatus": .pingStatus
            case "PlatformTypes": .platformTypes
            case "DocumentName": .documentName
            case "ActivationIds": .activationIds
            case "IamRole": .iamRole
            case "ResourceType": .resourceType
            case "AssociationStatus": .associationStatus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instanceIds: "InstanceIds"
        case .agentVersion: "AgentVersion"
        case .pingStatus: "PingStatus"
        case .platformTypes: "PlatformTypes"
        case .documentName: "DocumentName"
        case .activationIds: "ActivationIds"
        case .iamRole: "IamRole"
        case .resourceType: "ResourceType"
        case .associationStatus: "AssociationStatus"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.InstancePropertyFilter {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instanceIds
        case agentVersion
        case pingStatus
        case platformTypes
        case documentName
        case activationIds
        case iamRole
        case resourceType
        case associationStatus
        case other(String)
    }
}
