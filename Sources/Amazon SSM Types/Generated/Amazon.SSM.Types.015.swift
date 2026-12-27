import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataValue: Hashable, Sendable, JSON.Coded {
        @Named("Value")
        public var value: String?

        public init(value: String? = nil) {
            self.value = value
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOpsMetadataResult: Hashable, Sendable, JSON.Coded {
        @Named("OpsMetadataArn")
        public var opsMetadataArn: String?

        public init(opsMetadataArn: String? = nil) {
            self.opsMetadataArn = opsMetadataArn
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchFilterGroup: Hashable, Sendable, JSON.Coded {
        @Named("PatchFilters")
        public var patchFilters: [Amazon.SSM.PatchFilter]

        public init(patchFilters: [Amazon.SSM.PatchFilter]) {
            self.patchFilters = patchFilters
        }
    }
}
