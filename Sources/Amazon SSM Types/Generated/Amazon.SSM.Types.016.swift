import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchRuleGroup: Hashable, Sendable, JSON.Coded {
        @Named("PatchRules")
        public var patchRules: [Amazon.SSM.PatchRule]

        public init(patchRules: [Amazon.SSM.PatchRule]) {
            self.patchRules = patchRules
        }
    }
}

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchSource: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Products")
        public var products: [String]
        @Named("Configuration")
        public var configuration: String

        public init(name: String, products: [String], configuration: String) {
            self.name = name
            self.products = products
            self.configuration = configuration
        }
    }
}

extension Amazon.SSM.PatchSource: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "products": products as Any,
                "configuration": "hidden",
            ],
            displayStyle: .struct
        )
    }
}
