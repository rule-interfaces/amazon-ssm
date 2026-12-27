import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowTarget: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String?
        @Named("WindowTargetId")
        public var windowTargetId: String?
        @Named("ResourceType")
        public var resourceType: Amazon.SSM.MaintenanceWindowTarget.ResourceType?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("OwnerInformation")
        public var ownerInformation: String?
        @Named("Name")
        public var name: String?
        @Named("Description")
        public var description: String?

        public init(
            windowId: String? = nil,
            windowTargetId: String? = nil,
            resourceType: Amazon.SSM.MaintenanceWindowTarget.ResourceType? = nil,
            targets: [Amazon.SSM.Target]? = nil,
            ownerInformation: String? = nil,
            name: String? = nil,
            description: String? = nil
        ) {
            self.windowId = windowId
            self.windowTargetId = windowTargetId
            self.resourceType = resourceType
            self.targets = targets
            self.ownerInformation = ownerInformation
            self.name = name
            self.description = description
        }
    }
}

extension Amazon.SSM.MaintenanceWindowTarget.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INSTANCE": .instance
            case "RESOURCE_GROUP": .resourceGroup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instance: "INSTANCE"
        case .resourceGroup: "RESOURCE_GROUP"
        case .other(let value): value
        }
    }
}

extension Amazon.SSM.MaintenanceWindowTarget {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instance
        case resourceGroup
        case other(String)
    }
}

extension Amazon.SSM.MaintenanceWindowTarget: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "windowId": windowId as Any,
                "windowTargetId": windowTargetId as Any,
                "resourceType": resourceType as Any,
                "targets": targets as Any,
                "ownerInformation": ownerInformation.map { _ in "hidden" } as Any,
                "name": name as Any,
                "description": description.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
