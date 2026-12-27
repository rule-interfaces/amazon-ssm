import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceInformation: Hashable, Sendable, JSON.Coded {
        @Named("InstanceId")
        public var instanceId: String?
        @Named("PingStatus")
        public var pingStatus: Amazon.SSM.InstanceInformation.PingStatus?
        @Named("LastPingDateTime")
        public var lastPingDateTime: Double?
        @Named("AgentVersion")
        public var agentVersion: String?
        @Named("IsLatestVersion")
        public var isLatestVersion: Bool?
        @Named("PlatformType")
        public var platformType: Amazon.SSM.InstanceInformation.PlatformType?
        @Named("PlatformName")
        public var platformName: String?
        @Named("PlatformVersion")
        public var platformVersion: String?
        @Named("ActivationId")
        public var activationId: String?
        @Named("IamRole")
        public var iamRole: String?
        @Named("RegistrationDate")
        public var registrationDate: Double?
        @Named("ResourceType")
        public var resourceType: Amazon.SSM.InstanceInformation.ResourceType?
        @Named("Name")
        public var name: String?
        @Named("IPAddress")
        public var ipAddress: String?
        @Named("ComputerName")
        public var computerName: String?
        @Named("AssociationStatus")
        public var associationStatus: String?
        @Named("LastAssociationExecutionDate")
        public var lastAssociationExecutionDate: Double?
        @Named("LastSuccessfulAssociationExecutionDate")
        public var lastSuccessfulAssociationExecutionDate: Double?
        @Named("AssociationOverview")
        public var associationOverview: Amazon.SSM.InstanceAggregatedAssociationOverview?
        @Named("SourceId")
        public var sourceId: String?
        @Named("SourceType")
        public var sourceType: Amazon.SSM.InstanceInformation.SourceType?
        @Named("SourceLocation")
        public var sourceLocation: String?

        public init(
            instanceId: String? = nil,
            pingStatus: Amazon.SSM.InstanceInformation.PingStatus? = nil,
            lastPingDateTime: Double? = nil,
            agentVersion: String? = nil,
            isLatestVersion: Bool? = nil,
            platformType: Amazon.SSM.InstanceInformation.PlatformType? = nil,
            platformName: String? = nil,
            platformVersion: String? = nil,
            activationId: String? = nil,
            iamRole: String? = nil,
            registrationDate: Double? = nil,
            resourceType: Amazon.SSM.InstanceInformation.ResourceType? = nil,
            name: String? = nil,
            ipAddress: String? = nil,
            computerName: String? = nil,
            associationStatus: String? = nil,
            lastAssociationExecutionDate: Double? = nil,
            lastSuccessfulAssociationExecutionDate: Double? = nil,
            associationOverview: Amazon.SSM.InstanceAggregatedAssociationOverview? = nil,
            sourceId: String? = nil,
            sourceType: Amazon.SSM.InstanceInformation.SourceType? = nil,
            sourceLocation: String? = nil
        ) {
            self.instanceId = instanceId
            self.pingStatus = pingStatus
            self.lastPingDateTime = lastPingDateTime
            self.agentVersion = agentVersion
            self.isLatestVersion = isLatestVersion
            self.platformType = platformType
            self.platformName = platformName
            self.platformVersion = platformVersion
            self.activationId = activationId
            self.iamRole = iamRole
            self.registrationDate = registrationDate
            self.resourceType = resourceType
            self.name = name
            self.ipAddress = ipAddress
            self.computerName = computerName
            self.associationStatus = associationStatus
            self.lastAssociationExecutionDate = lastAssociationExecutionDate
            self.lastSuccessfulAssociationExecutionDate = lastSuccessfulAssociationExecutionDate
            self.associationOverview = associationOverview
            self.sourceId = sourceId
            self.sourceType = sourceType
            self.sourceLocation = sourceLocation
        }
    }
}

extension Amazon.SSM.InstanceInformation.PingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Online": .online
            case "ConnectionLost": .connectionLost
            case "Inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .online: "Online"
        case .connectionLost: "ConnectionLost"
        case .inactive: "Inactive"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.InstanceInformation.PlatformType {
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

extension Amazon.SSM.InstanceInformation.ResourceType {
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

extension Amazon.SSM.InstanceInformation.SourceType {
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

extension Amazon.SSM.InstanceInformation {
    public enum PingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case online
        case connectionLost
        case inactive
        case other(String)
    }
}

extension Amazon.SSM.InstanceInformation {
    public enum PlatformType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case linux
        case macOs
        case other(String)
    }
}

extension Amazon.SSM.InstanceInformation {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managedInstance
        case ec2Instance
        case other(String)
    }
}

extension Amazon.SSM.InstanceInformation {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsEc2Instance
        case awsIoTThing
        case awsSsmManagedInstance
        case microsoftComputeVirtualMachines
        case computeGoogleapisComInstance
        case other(String)
    }
}

extension Amazon.SSM.InstanceInformation: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "instanceId": instanceId as Any,
                "pingStatus": pingStatus as Any,
                "lastPingDateTime": lastPingDateTime as Any,
                "agentVersion": agentVersion as Any,
                "isLatestVersion": isLatestVersion as Any,
                "platformType": platformType as Any,
                "platformName": platformName as Any,
                "platformVersion": platformVersion as Any,
                "activationId": activationId as Any,
                "iamRole": iamRole as Any,
                "registrationDate": registrationDate as Any,
                "resourceType": resourceType as Any,
                "name": name as Any,
                "ipAddress": ipAddress.map { _ in "hidden" } as Any,
                "computerName": computerName as Any,
                "associationStatus": associationStatus as Any,
                "lastAssociationExecutionDate": lastAssociationExecutionDate as Any,
                "lastSuccessfulAssociationExecutionDate": lastSuccessfulAssociationExecutionDate as Any,
                "associationOverview": associationOverview as Any,
                "sourceId": sourceId as Any,
                "sourceType": sourceType as Any,
                "sourceLocation": sourceLocation as Any,
            ],
            displayStyle: .struct
        )
    }
}
