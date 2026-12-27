import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlarmConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("Alarms")
        public var alarms: [Amazon.SSM.Alarm]
        @Named("IgnorePollAlarmFailure")
        public var ignorePollAlarmFailure: Bool?

        public init(alarms: [Amazon.SSM.Alarm], ignorePollAlarmFailure: Bool? = nil) {
            self.alarms = alarms
            self.ignorePollAlarmFailure = ignorePollAlarmFailure
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAssociationResult: Hashable, Sendable, JSON.Coded {
        @Named("AssociationDescription")
        public var associationDescription: Amazon.SSM.AssociationDescription?

        public init(associationDescription: Amazon.SSM.AssociationDescription? = nil) {
            self.associationDescription = associationDescription
        }
    }
}
