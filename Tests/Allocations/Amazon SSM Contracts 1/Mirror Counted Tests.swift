#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_SSM_Contracts_1
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Mirrors of requests that hide a value`() {
            Self.record("AmazonSSMContracts1.Request.CreateAssociation.customMirror", expected: 5) {
                Benchmark.consume(AmazonSSMContracts1.Request.CreateAssociation(name: "a").customMirror)
            }
            Self.record("AmazonSSMContracts1.Request.RegisterTaskWithMaintenanceWindow.customMirror", expected: 6) {
                Benchmark.consume(
                    AmazonSSMContracts1.Request.RegisterTaskWithMaintenanceWindow(
                        windowId: "a",
                        taskArn: "a",
                        taskType: AmazonSSMContracts1.Request.RegisterTaskWithMaintenanceWindow.TaskType.runCommand
                    ).customMirror
                )
            }
            Self.record("AmazonSSMContracts1.Request.SendCommand.customMirror", expected: 5) {
                Benchmark.consume(AmazonSSMContracts1.Request.SendCommand(documentName: "a").customMirror)
            }
            Self.record("AmazonSSMContracts1.Request.UpdateAssociation.customMirror", expected: 5) {
                Benchmark.consume(AmazonSSMContracts1.Request.UpdateAssociation(associationId: "a").customMirror)
            }
            Self.record("AmazonSSMContracts1.Request.UpdateMaintenanceWindowTask.customMirror", expected: 6) {
                Benchmark.consume(AmazonSSMContracts1.Request.UpdateMaintenanceWindowTask(windowId: "a", windowTaskId: "a").customMirror)
            }
        }
    }
#endif
