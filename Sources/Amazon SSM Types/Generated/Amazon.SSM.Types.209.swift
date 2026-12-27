import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceSetting: Hashable, Sendable, JSON.Coded {
        @Named("SettingId")
        public var settingId: String?
        @Named("SettingValue")
        public var settingValue: String?
        @Named("LastModifiedDate")
        public var lastModifiedDate: Double?
        @Named("LastModifiedUser")
        public var lastModifiedUser: String?
        @Named("ARN")
        public var arn: String?
        @Named("Status")
        public var status: String?

        public init(settingId: String? = nil, settingValue: String? = nil, lastModifiedDate: Double? = nil, lastModifiedUser: String? = nil, arn: String? = nil, status: String? = nil) {
            self.settingId = settingId
            self.settingValue = settingValue
            self.lastModifiedDate = lastModifiedDate
            self.lastModifiedUser = lastModifiedUser
            self.arn = arn
            self.status = status
        }
    }
}
