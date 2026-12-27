import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceInfo: Hashable, Sendable, JSON.Coded {
        @Named("AgentType")
        public var agentType: String?
        @Named("AgentVersion")
        public var agentVersion: String?
        @Named("ComputerName")
        public var computerName: String?
        @Named("InstanceStatus")
        public var instanceStatus: String?
        @Named("IpAddress")
        public var ipAddress: String?
        @Named("ManagedStatus")
        public var managedStatus: Amazon.SSM.InstanceInfo.ManagedStatus?
        @Named("Name")
        public var name: String?
        @Named("PlatformType")
        public var platformType: Amazon.SSM.InstanceInfo.PlatformType?
        @Named("PlatformName")
        public var platformName: String?
        @Named("PlatformVersion")
        public var platformVersion: String?
        @Named("ResourceType")
        public var resourceType: Amazon.SSM.InstanceInfo.ResourceType?
        @Named("SourceType")
        public var sourceType: Amazon.SSM.InstanceInfo.SourceType?
        @Named("SourceId")
        public var sourceId: String?
        @Named("SourceLocation")
        public var sourceLocation: String?
        @Named("AvailabilityZone")
        public var availabilityZone: String?
        @Named("AvailabilityZoneId")
        public var availabilityZoneId: String?

        public init(
            agentType: String? = nil,
            agentVersion: String? = nil,
            computerName: String? = nil,
            instanceStatus: String? = nil,
            ipAddress: String? = nil,
            managedStatus: Amazon.SSM.InstanceInfo.ManagedStatus? = nil,
            name: String? = nil,
            platformType: Amazon.SSM.InstanceInfo.PlatformType? = nil,
            platformName: String? = nil,
            platformVersion: String? = nil,
            resourceType: Amazon.SSM.InstanceInfo.ResourceType? = nil,
            sourceType: Amazon.SSM.InstanceInfo.SourceType? = nil,
            sourceId: String? = nil,
            sourceLocation: String? = nil,
            availabilityZone: String? = nil,
            availabilityZoneId: String? = nil
        ) {
            self.agentType = agentType
            self.agentVersion = agentVersion
            self.computerName = computerName
            self.instanceStatus = instanceStatus
            self.ipAddress = ipAddress
            self.managedStatus = managedStatus
            self.name = name
            self.platformType = platformType
            self.platformName = platformName
            self.platformVersion = platformVersion
            self.resourceType = resourceType
            self.sourceType = sourceType
            self.sourceId = sourceId
            self.sourceLocation = sourceLocation
            self.availabilityZone = availabilityZone
            self.availabilityZoneId = availabilityZoneId
        }
    }
}

extension Amazon.SSM.InstanceInfo.ManagedStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "All": .all
            case "Managed": .managed
            case "Unmanaged": .unmanaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "All"
        case .managed: "Managed"
        case .unmanaged: "Unmanaged"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.InstanceInfo.PlatformType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Windows": .windows
            case "Linux": .linux
            case "MacOS": .macOs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "Windows"
        case .linux: "Linux"
        case .macOs: "MacOS"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.InstanceInfo.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ManagedInstance": .managedInstance
            case "EC2Instance": .ec2Instance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managedInstance: "ManagedInstance"
        case .ec2Instance: "EC2Instance"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.InstanceInfo.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWS::EC2::Instance": .awsEc2Instance
            case "AWS::IoT::Thing": .awsIoTThing
            case "AWS::SSM::ManagedInstance": .awsSsmManagedInstance
            case "Microsoft.Compute/virtualMachines": .microsoftComputeVirtualMachines
            case "compute.googleapis.com/Instance": .computeGoogleapisComInstance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awsEc2Instance: "AWS::EC2::Instance"
        case .awsIoTThing: "AWS::IoT::Thing"
        case .awsSsmManagedInstance: "AWS::SSM::ManagedInstance"
        case .microsoftComputeVirtualMachines: "Microsoft.Compute/virtualMachines"
        case .computeGoogleapisComInstance: "compute.googleapis.com/Instance"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.InstanceInfo {
    public enum ManagedStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case managed
        case unmanaged
        case other(String)
    }
}

extension Amazon.SSM.InstanceInfo {
    public enum PlatformType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case linux
        case macOs
        case other(String)
    }
}

extension Amazon.SSM.InstanceInfo {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managedInstance
        case ec2Instance
        case other(String)
    }
}

extension Amazon.SSM.InstanceInfo {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsEc2Instance
        case awsIoTThing
        case awsSsmManagedInstance
        case microsoftComputeVirtualMachines
        case computeGoogleapisComInstance
        case other(String)
    }
}

extension Amazon.SSM.InstanceInfo: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "agentType": agentType as Any,
                "agentVersion": agentVersion as Any,
                "computerName": computerName as Any,
                "instanceStatus": instanceStatus as Any,
                "ipAddress": ipAddress.map { _ in "hidden" } as Any,
                "managedStatus": managedStatus as Any,
                "name": name as Any,
                "platformType": platformType as Any,
                "platformName": platformName as Any,
                "platformVersion": platformVersion as Any,
                "resourceType": resourceType as Any,
                "sourceType": sourceType as Any,
                "sourceId": sourceId as Any,
                "sourceLocation": sourceLocation as Any,
                "availabilityZone": availabilityZone as Any,
                "availabilityZoneId": availabilityZoneId as Any,
            ],
            displayStyle: .struct
        )
    }
}
