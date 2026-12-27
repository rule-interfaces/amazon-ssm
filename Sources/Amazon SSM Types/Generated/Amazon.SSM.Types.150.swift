import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateMaintenanceWindowResult: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String?
        @Named("Name")
        public var name: String?
        @Named("Description")
        public var description: String?
        @Named("StartDate")
        public var startDate: String?
        @Named("EndDate")
        public var endDate: String?
        @Named("Schedule")
        public var schedule: String?
        @Named("ScheduleTimezone")
        public var scheduleTimezone: String?
        @Named("ScheduleOffset")
        public var scheduleOffset: Int32?
        @Named("Duration")
        public var duration: Int32?
        @Named("Cutoff")
        public var cutoff: Int32?
        @Named("AllowUnassociatedTargets")
        public var allowUnassociatedTargets: Bool?
        @Named("Enabled")
        public var enabled: Bool?

        public init(
            windowId: String? = nil,
            name: String? = nil,
            description: String? = nil,
            startDate: String? = nil,
            endDate: String? = nil,
            schedule: String? = nil,
            scheduleTimezone: String? = nil,
            scheduleOffset: Int32? = nil,
            duration: Int32? = nil,
            cutoff: Int32? = nil,
            allowUnassociatedTargets: Bool? = nil,
            enabled: Bool? = nil
        ) {
            self.windowId = windowId
            self.name = name
            self.description = description
            self.startDate = startDate
            self.endDate = endDate
            self.schedule = schedule
            self.scheduleTimezone = scheduleTimezone
            self.scheduleOffset = scheduleOffset
            self.duration = duration
            self.cutoff = cutoff
            self.allowUnassociatedTargets = allowUnassociatedTargets
            self.enabled = enabled
        }
    }
}

extension Amazon.SSM.UpdateMaintenanceWindowResult: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "windowId": windowId as Any,
                "name": name as Any,
                "description": description.map { _ in "hidden" } as Any,
                "startDate": startDate as Any,
                "endDate": endDate as Any,
                "schedule": schedule as Any,
                "scheduleTimezone": scheduleTimezone as Any,
                "scheduleOffset": scheduleOffset as Any,
                "duration": duration as Any,
                "cutoff": cutoff as Any,
                "allowUnassociatedTargets": allowUnassociatedTargets as Any,
                "enabled": enabled as Any,
            ],
            displayStyle: .struct
        )
    }
}
