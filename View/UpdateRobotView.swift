import SwiftUI

struct UpdateRobotView: View {
    @ObservedObject var vm: RobotViewModel
    @State var robot: Robot
    @Environment(\.dismiss) var dismiss

    var body: some View {
        Form {
            RobotForm(robot: $robot)
            Button("Update") {
                vm.save(robot)
                dismiss()
            }
        }
    }
}