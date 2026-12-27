import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeployablePatchSnapshotForInstanceResult: Hashable, Sendable, JSON.Coded {
        @Named("InstanceId")
        public var instanceId: String?
        @Named("SnapshotId")
        public var snapshotId: String?
        @Named("SnapshotDownloadUrl")
        public var snapshotDownloadUrl: String?
        @Named("Product")
        public var product: String?

        public init(instanceId: String? = nil, snapshotId: String? = nil, snapshotDownloadUrl: String? = nil, product: String? = nil) {
            self.instanceId = instanceId
            self.snapshotId = snapshotId
            self.snapshotDownloadUrl = snapshotDownloadUrl
            self.product = product
        }
    }
}
