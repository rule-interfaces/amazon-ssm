public import Amazon_SSM

extension Amazon.SSM.API {
    public enum Laws {}
}

extension Amazon.SSM.API.Laws {
    public static func reads(_ call: Amazon.SSM.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SSM.API.router)
    }
}
