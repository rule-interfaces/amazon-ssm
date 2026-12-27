import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceWindowStepFunctionsParameters: Hashable, Sendable, JSON.Coded {
        @Named("Input")
        public var input: String?
        @Named("Name")
        public var name: String?

        public init(input: String? = nil, name: String? = nil) {
            self.input = input
            self.name = name
        }
    }
}

extension Amazon.SSM.MaintenanceWindowStepFunctionsParameters: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "input": input.map { _ in "hidden" } as Any,
                "name": name as Any,
            ],
            displayStyle: .struct
        )
    }
}
