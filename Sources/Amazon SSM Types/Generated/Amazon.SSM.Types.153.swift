import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOpsMetadataResult: Hashable, Sendable, JSON.Coded {
        @Named("OpsMetadataArn")
        public var opsMetadataArn: String?

        public init(opsMetadataArn: String? = nil) {
            self.opsMetadataArn = opsMetadataArn
        }
    }
}
