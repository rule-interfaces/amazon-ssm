import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowLambdaParameters: Hashable, Sendable, JSON.Coded {
        @Named("ClientContext")
        public var clientContext: String?
        @Named("Qualifier")
        public var qualifier: String?
        @Named("Payload")
        public var payload: IETF.RFC.`4648`.Base64.Bytes?

        public init(clientContext: String? = nil, qualifier: String? = nil, payload: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.clientContext = clientContext
            self.qualifier = qualifier
            self.payload = payload
        }
    }
}

extension Amazon.SSM.MaintenanceWindowLambdaParameters: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientContext": clientContext as Any,
                "qualifier": qualifier as Any,
                "payload": payload.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
