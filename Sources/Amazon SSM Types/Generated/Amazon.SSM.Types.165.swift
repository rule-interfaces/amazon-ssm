import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceDataSyncDestinationDataSharing: Hashable, Sendable, JSON.Coded {
        @Named("DestinationDataSharingType")
        public var destinationDataSharingType: String?

        public init(destinationDataSharingType: String? = nil) {
            self.destinationDataSharingType = destinationDataSharingType
        }
    }
}
