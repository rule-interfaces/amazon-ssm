import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceDataSyncS3Destination: Hashable, Sendable, JSON.Coded {
        @Named("BucketName")
        public var bucketName: String
        @Named("SyncFormat")
        public let syncFormat: Amazon.SSM.ResourceDataSyncS3Destination.SyncFormat
        @Named("Region")
        public var region: String
        @Named("Prefix")
        public var prefix: String?
        @Named("AWSKMSKeyARN")
        public var awskmsKeyArn: String?
        @Named("DestinationDataSharing")
        public var destinationDataSharing: Amazon.SSM.ResourceDataSyncDestinationDataSharing?

        public init(bucketName: String, region: String, prefix: String? = nil, awskmsKeyArn: String? = nil, destinationDataSharing: Amazon.SSM.ResourceDataSyncDestinationDataSharing? = nil) {
            self.bucketName = bucketName
            self.region = region
            self.prefix = prefix
            self.awskmsKeyArn = awskmsKeyArn
            self.destinationDataSharing = destinationDataSharing
            self.syncFormat = .jsonSerDe
        }

        private init(
            bucketName: String,
            syncFormat: Amazon.SSM.ResourceDataSyncS3Destination.SyncFormat,
            region: String,
            prefix: String?,
            awskmsKeyArn: String?,
            destinationDataSharing: Amazon.SSM.ResourceDataSyncDestinationDataSharing?
        ) {
            self.bucketName = bucketName
            self.syncFormat = syncFormat
            self.region = region
            self.prefix = prefix
            self.awskmsKeyArn = awskmsKeyArn
            self.destinationDataSharing = destinationDataSharing
        }
    }
}

extension Amazon.SSM.ResourceDataSyncS3Destination.SyncFormat {
    public var description: String { rawValue }
}

extension Amazon.SSM.ResourceDataSyncS3Destination {
    public enum SyncFormat: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonSerDe = "JsonSerDe"
    }
}
