import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateMaintenanceWindowTargetResult: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String?
        @Named("WindowTargetId")
        public var windowTargetId: String?
        @Named("Targets")
        public var targets: [Amazon.SSM.Target]?
        @Named("OwnerInformation")
        public var ownerInformation: String?
        @Named("Name")
        public var name: String?
        @Named("Description")
        public var description: String?

        public init(windowId: String? = nil, windowTargetId: String? = nil, targets: [Amazon.SSM.Target]? = nil, ownerInformation: String? = nil, name: String? = nil, description: String? = nil) {
            self.windowId = windowId
            self.windowTargetId = windowTargetId
            self.targets = targets
            self.ownerInformation = ownerInformation
            self.name = name
            self.description = description
        }
    }
}

extension Amazon.SSM.UpdateMaintenanceWindowTargetResult: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "windowId": windowId as Any,
                "windowTargetId": windowTargetId as Any,
                "targets": targets as Any,
                "ownerInformation": ownerInformation.map { _ in "hidden" } as Any,
                "name": name as Any,
                "description": description.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
