import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterTaskWithMaintenanceWindowResult: Hashable, Sendable, JSON.Coded {
        @Named("WindowTaskId")
        public var windowTaskId: String?

        public init(windowTaskId: String? = nil) {
            self.windowTaskId = windowTaskId
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResetServiceSettingResult: Hashable, Sendable, JSON.Coded {
        @Named("ServiceSetting")
        public var serviceSetting: Amazon.SSM.ServiceSetting?

        public init(serviceSetting: Amazon.SSM.ServiceSetting? = nil) {
            self.serviceSetting = serviceSetting
        }
    }
}
