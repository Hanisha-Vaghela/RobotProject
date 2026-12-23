import SwiftUI

struct AddRobotView: View {
    @ObservedObject var vm: RobotViewModel
    @State private var robot = Robot()
    @Environment(\.dismiss) var dismiss

    var body: some View {
        Form {
            RobotForm(robot: $robot)
            Button("Save") {
                vm.save(robot)
                dismiss()
            }
        }
        .navigationTitle("Add Robot")
    }
}