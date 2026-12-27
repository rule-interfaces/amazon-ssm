import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetServiceSettingResult: Hashable, Sendable, JSON.Coded {
        @Named("ServiceSetting")
        public var serviceSetting: Amazon.SSM.ServiceSetting?

        public init(serviceSetting: Amazon.SSM.ServiceSetting? = nil) {
            self.serviceSetting = serviceSetting
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelParameterVersionResult: Hashable, Sendable, JSON.Coded {
        @Named("InvalidLabels")
        public var invalidLabels: [String]?
        @Named("ParameterVersion")
        public var parameterVersion: Int64?

        public init(invalidLabels: [String]? = nil, parameterVersion: Int64? = nil) {
            self.invalidLabels = invalidLabels
            self.parameterVersion = parameterVersion
        }
    }
}
