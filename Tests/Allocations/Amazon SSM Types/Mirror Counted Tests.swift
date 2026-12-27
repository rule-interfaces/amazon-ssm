#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_SSM_Types
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Mirrors of types that hide a value`() {
            Self.record("Amazon.SSM.AssociationDescription.customMirror", expected: 7) {
                Benchmark.consume(Amazon.SSM.AssociationDescription().customMirror)
            }
            Self.record("Amazon.SSM.AssociationVersionInfo.customMirror", expected: 5) {
                Benchmark.consume(Amazon.SSM.AssociationVersionInfo().customMirror)
            }
            Self.record("Amazon.SSM.Command.customMirror", expected: 5) {
                Benchmark.consume(Amazon.SSM.Command().customMirror)
            }
            Self.record("Amazon.SSM.CreateAssociationBatchRequestEntry.customMirror", expected: 5) {
                Benchmark.consume(Amazon.SSM.CreateAssociationBatchRequestEntry(name: "a").customMirror)
            }
            Self.record("Amazon.SSM.GetMaintenanceWindowTaskResult.customMirror", expected: 6) {
                Benchmark.consume(Amazon.SSM.GetMaintenanceWindowTaskResult().customMirror)
            }
            Self.record("Amazon.SSM.MaintenanceWindowRunCommandParameters.customMirror", expected: 5) {
                Benchmark.consume(Amazon.SSM.MaintenanceWindowRunCommandParameters().customMirror)
            }
            Self.record("Amazon.SSM.MaintenanceWindowTask.customMirror", expected: 5) {
                Benchmark.consume(Amazon.SSM.MaintenanceWindowTask().customMirror)
            }
            Self.record("Amazon.SSM.UpdateMaintenanceWindowTaskResult.customMirror", expected: 6) {
                Benchmark.consume(Amazon.SSM.UpdateMaintenanceWindowTaskResult().customMirror)
            }
        }
    }
#endif
