import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SSM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribePatchGroupStateResult: Hashable, Sendable, JSON.Coded {
        @Named("Instances")
        public var instances: Int32?
        @Named("InstancesWithInstalledPatches")
        public var instancesWithInstalledPatches: Int32?
        @Named("InstancesWithInstalledOtherPatches")
        public var instancesWithInstalledOtherPatches: Int32?
        @Named("InstancesWithInstalledPendingRebootPatches")
        public var instancesWithInstalledPendingRebootPatches: Int32?
        @Named("InstancesWithInstalledRejectedPatches")
        public var instancesWithInstalledRejectedPatches: Int32?
        @Named("InstancesWithMissingPatches")
        public var instancesWithMissingPatches: Int32?
        @Named("InstancesWithFailedPatches")
        public var instancesWithFailedPatches: Int32?
        @Named("InstancesWithNotApplicablePatches")
        public var instancesWithNotApplicablePatches: Int32?
        @Named("InstancesWithUnreportedNotApplicablePatches")
        public var instancesWithUnreportedNotApplicablePatches: Int32?
        @Named("InstancesWithCriticalNonCompliantPatches")
        public var instancesWithCriticalNonCompliantPatches: Int32?
        @Named("InstancesWithSecurityNonCompliantPatches")
        public var instancesWithSecurityNonCompliantPatches: Int32?
        @Named("InstancesWithOtherNonCompliantPatches")
        public var instancesWithOtherNonCompliantPatches: Int32?
        @Named("InstancesWithAvailableSecurityUpdates")
        public var instancesWithAvailableSecurityUpdates: Int32?

        public init(
            instances: Int32? = nil,
            instancesWithInstalledPatches: Int32? = nil,
            instancesWithInstalledOtherPatches: Int32? = nil,
            instancesWithInstalledPendingRebootPatches: Int32? = nil,
            instancesWithInstalledRejectedPatches: Int32? = nil,
            instancesWithMissingPatches: Int32? = nil,
            instancesWithFailedPatches: Int32? = nil,
            instancesWithNotApplicablePatches: Int32? = nil,
            instancesWithUnreportedNotApplicablePatches: Int32? = nil,
            instancesWithCriticalNonCompliantPatches: Int32? = nil,
            instancesWithSecurityNonCompliantPatches: Int32? = nil,
            instancesWithOtherNonCompliantPatches: Int32? = nil,
            instancesWithAvailableSecurityUpdates: Int32? = nil
        ) {
            self.instances = instances
            self.instancesWithInstalledPatches = instancesWithInstalledPatches
            self.instancesWithInstalledOtherPatches = instancesWithInstalledOtherPatches
            self.instancesWithInstalledPendingRebootPatches = instancesWithInstalledPendingRebootPatches
            self.instancesWithInstalledRejectedPatches = instancesWithInstalledRejectedPatches
            self.instancesWithMissingPatches = instancesWithMissingPatches
            self.instancesWithFailedPatches = instancesWithFailedPatches
            self.instancesWithNotApplicablePatches = instancesWithNotApplicablePatches
            self.instancesWithUnreportedNotApplicablePatches = instancesWithUnreportedNotApplicablePatches
            self.instancesWithCriticalNonCompliantPatches = instancesWithCriticalNonCompliantPatches
            self.instancesWithSecurityNonCompliantPatches = instancesWithSecurityNonCompliantPatches
            self.instancesWithOtherNonCompliantPatches = instancesWithOtherNonCompliantPatches
            self.instancesWithAvailableSecurityUpdates = instancesWithAvailableSecurityUpdates
        }
    }
}
