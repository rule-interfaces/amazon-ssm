import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeFilter: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: Amazon.SSM.NodeFilter.Key
        @Named("Values")
        public var values: [String]
        @Named("Type")
        public var type: Amazon.SSM.NodeFilter.TypeValue?

        public init(key: Amazon.SSM.NodeFilter.Key, values: [String], type: Amazon.SSM.NodeFilter.TypeValue? = nil) {
            self.key = key
            self.values = values
            self.type = type
        }
    }
}

extension Amazon.SSM.NodeFilter.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AgentType": .agentType
            case "AgentVersion": .agentVersion
            case "ComputerName": .computerName
            case "InstanceId": .instanceId
            case "InstanceStatus": .instanceStatus
            case "IpAddress": .ipAddress
            case "ManagedStatus": .managedStatus
            case "PlatformName": .platformName
            case "PlatformType": .platformType
            case "PlatformVersion": .platformVersion
            case "ResourceType": .resourceType
            case "OrganizationalUnitId": .organizationalUnitId
            case "OrganizationalUnitPath": .organizationalUnitPath
            case "Region": .region
            case "AccountId": .accountId
            case "SourceType": .sourceType
            case "SourceId": .sourceId
            case "SourceLocation": .sourceLocation
            case "AvailabilityZone": .availabilityZone
            case "AvailabilityZoneId": .availabilityZoneId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agentType: "AgentType"
        case .agentVersion: "AgentVersion"
        case .computerName: "ComputerName"
        case .instanceId: "InstanceId"
        case .instanceStatus: "InstanceStatus"
        case .ipAddress: "IpAddress"
        case .managedStatus: "ManagedStatus"
        case .platformName: "PlatformName"
        case .platformType: "PlatformType"
        case .platformVersion: "PlatformVersion"
        case .resourceType: "ResourceType"
        case .organizationalUnitId: "OrganizationalUnitId"
        case .organizationalUnitPath: "OrganizationalUnitPath"
        case .region: "Region"
        case .accountId: "AccountId"
        case .sourceType: "SourceType"
        case .sourceId: "SourceId"
        case .sourceLocation: "SourceLocation"
        case .availabilityZone: "AvailabilityZone"
        case .availabilityZoneId: "AvailabilityZoneId"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.NodeFilter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Equal": .equal
            case "NotEqual": .notEqual
            case "BeginWith": .beginWith
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equal: "Equal"
        case .notEqual: "NotEqual"
        case .beginWith: "BeginWith"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.NodeFilter {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agentType
        case agentVersion
        case computerName
        case instanceId
        case instanceStatus
        case ipAddress
        case managedStatus
        case platformName
        case platformType
        case platformVersion
        case resourceType
        case organizationalUnitId
        case organizationalUnitPath
        case region
        case accountId
        case sourceType
        case sourceId
        case sourceLocation
        case availabilityZone
        case availabilityZoneId
        case other(String)
    }
}

extension Amazon.SSM.NodeFilter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equal
        case notEqual
        case beginWith
        case other(String)
    }
}
