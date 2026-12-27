import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceProperty: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String?
        @Named("InstanceId")
        public var instanceId: String?
        @Named("InstanceType")
        public var instanceType: String?
        @Named("InstanceRole")
        public var instanceRole: String?
        @Named("KeyName")
        public var keyName: String?
        @Named("InstanceState")
        public var instanceState: String?
        @Named("Architecture")
        public var architecture: String?
        @Named("IPAddress")
        public var ipAddress: String?
        @Named("LaunchTime")
        public var launchTime: Double?
        @Named("PingStatus")
        public var pingStatus: Amazon.SSM.InstanceProperty.PingStatus?
        @Named("LastPingDateTime")
        public var lastPingDateTime: Double?
        @Named("AgentVersion")
        public var agentVersion: String?
        @Named("PlatformType")
        public var platformType: Amazon.SSM.InstanceProperty.PlatformType?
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
        public var resourceType: String?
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
        public var sourceType: Amazon.SSM.InstanceProperty.SourceType?
        @Named("SourceLocation")
        public var sourceLocation: String?
        @Named("AvailabilityZone")
        public var availabilityZone: String?

        public init(
            name: String? = nil,
            instanceId: String? = nil,
            instanceType: String? = nil,
            instanceRole: String? = nil,
            keyName: String? = nil,
            instanceState: String? = nil,
            architecture: String? = nil,
            ipAddress: String? = nil,
            launchTime: Double? = nil,
            pingStatus: Amazon.SSM.InstanceProperty.PingStatus? = nil,
            lastPingDateTime: Double? = nil,
            agentVersion: String? = nil,
            platformType: Amazon.SSM.InstanceProperty.PlatformType? = nil,
            platformName: String? = nil,
            platformVersion: String? = nil,
            activationId: String? = nil,
            iamRole: String? = nil,
            registrationDate: Double? = nil,
            resourceType: String? = nil,
            computerName: String? = nil,
            associationStatus: String? = nil,
            lastAssociationExecutionDate: Double? = nil,
            lastSuccessfulAssociationExecutionDate: Double? = nil,
            associationOverview: Amazon.SSM.InstanceAggregatedAssociationOverview? = nil,
            sourceId: String? = nil,
            sourceType: Amazon.SSM.InstanceProperty.SourceType? = nil,
            sourceLocation: String? = nil,
            availabilityZone: String? = nil
        ) {
            self.name = name
            self.instanceId = instanceId
            self.instanceType = instanceType
            self.instanceRole = instanceRole
            self.keyName = keyName
            self.instanceState = instanceState
            self.architecture = architecture
            self.ipAddress = ipAddress
            self.launchTime = launchTime
            self.pingStatus = pingStatus
            self.lastPingDateTime = lastPingDateTime
            self.agentVersion = agentVersion
            self.platformType = platformType
            self.platformName = platformName
            self.platformVersion = platformVersion
            self.activationId = activationId
            self.iamRole = iamRole
            self.registrationDate = registrationDate
            self.resourceType = resourceType
            self.computerName = computerName
            self.associationStatus = associationStatus
            self.lastAssociationExecutionDate = lastAssociationExecutionDate
            self.lastSuccessfulAssociationExecutionDate = lastSuccessfulAssociationExecutionDate
            self.associationOverview = associationOverview
            self.sourceId = sourceId
            self.sourceType = sourceType
            self.sourceLocation = sourceLocation
            self.availabilityZone = availabilityZone
        }
    }
}

extension Amazon.SSM.InstanceProperty.PingStatus {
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

extension Amazon.SSM.InstanceProperty.PlatformType {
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

extension Amazon.SSM.InstanceProperty.SourceType {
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

extension Amazon.SSM.InstanceProperty {
    public enum PingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case online
        case connectionLost
        case inactive
        case other(String)
    }
}

extension Amazon.SSM.InstanceProperty {
    public enum PlatformType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case linux
        case macOs
        case other(String)
    }
}

extension Amazon.SSM.InstanceProperty {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsEc2Instance
        case awsIoTThing
        case awsSsmManagedInstance
        case microsoftComputeVirtualMachines
        case computeGoogleapisComInstance
        case other(String)
    }
}

extension Amazon.SSM.InstanceProperty: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "instanceId": instanceId as Any,
                "instanceType": instanceType as Any,
                "instanceRole": instanceRole as Any,
                "keyName": keyName as Any,
                "instanceState": instanceState as Any,
                "architecture": architecture as Any,
                "ipAddress": ipAddress.map { _ in "hidden" } as Any,
                "launchTime": launchTime as Any,
                "pingStatus": pingStatus as Any,
                "lastPingDateTime": lastPingDateTime as Any,
                "agentVersion": agentVersion as Any,
                "platformType": platformType as Any,
                "platformName": platformName as Any,
                "platformVersion": platformVersion as Any,
                "activationId": activationId as Any,
                "iamRole": iamRole as Any,
                "registrationDate": registrationDate as Any,
                "resourceType": resourceType as Any,
                "computerName": computerName as Any,
                "associationStatus": associationStatus as Any,
                "lastAssociationExecutionDate": lastAssociationExecutionDate as Any,
                "lastSuccessfulAssociationExecutionDate": lastSuccessfulAssociationExecutionDate as Any,
                "associationOverview": associationOverview as Any,
                "sourceId": sourceId as Any,
                "sourceType": sourceType as Any,
                "sourceLocation": sourceLocation as Any,
                "availabilityZone": availabilityZone as Any,
            ],
            displayStyle: .struct
        )
    }
}
