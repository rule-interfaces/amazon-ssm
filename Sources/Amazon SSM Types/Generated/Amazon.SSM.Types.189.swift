import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowIdentity: Hashable, Sendable, JSON.Coded {
        @Named("WindowId")
        public var windowId: String?
        @Named("Name")
        public var name: String?
        @Named("Description")
        public var description: String?
        @Named("Enabled")
        public var enabled: Bool?
        @Named("Duration")
        public var duration: Int32?
        @Named("Cutoff")
        public var cutoff: Int32?
        @Named("Schedule")
        public var schedule: String?
        @Named("ScheduleTimezone")
        public var scheduleTimezone: String?
        @Named("ScheduleOffset")
        public var scheduleOffset: Int32?
        @Named("EndDate")
        public var endDate: String?
        @Named("StartDate")
        public var startDate: String?
        @Named("NextExecutionTime")
        public var nextExecutionTime: String?

        public init(
            windowId: String? = nil,
            name: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            duration: Int32? = nil,
            cutoff: Int32? = nil,
            schedule: String? = nil,
            scheduleTimezone: String? = nil,
            scheduleOffset: Int32? = nil,
            endDate: String? = nil,
            startDate: String? = nil,
            nextExecutionTime: String? = nil
        ) {
            self.windowId = windowId
            self.name = name
            self.description = description
            self.enabled = enabled
            self.duration = duration
            self.cutoff = cutoff
            self.schedule = schedule
            self.scheduleTimezone = scheduleTimezone
            self.scheduleOffset = scheduleOffset
            self.endDate = endDate
            self.startDate = startDate
            self.nextExecutionTime = nextExecutionTime
        }
    }
}

extension Amazon.SSM.MaintenanceWindowIdentity: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "windowId": windowId as Any,
                "name": name as Any,
                "description": description.map { _ in "hidden" } as Any,
                "enabled": enabled as Any,
                "duration": duration as Any,
                "cutoff": cutoff as Any,
                "schedule": schedule as Any,
                "scheduleTimezone": scheduleTimezone as Any,
                "scheduleOffset": scheduleOffset as Any,
                "endDate": endDate as Any,
                "startDate": startDate as Any,
                "nextExecutionTime": nextExecutionTime as Any,
            ],
            displayStyle: .struct
        )
    }
}
