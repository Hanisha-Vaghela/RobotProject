import SwiftUI

struct SavedRobotView: View {
    @ObservedObject var vm: RobotViewModel
    @State private var selected: Robot?

    var body: some View {
        List(vm.robots) { robot in
            NavigationLink(robot.name) {
                RobotDetailView(robot: robot)
            }
            .swipeActions(edge: .trailing) {
                Button("Delete", role: .destructive) { vm.delete(robot) }
            }
            .swipeActions(edge: .leading) {
                Button("Update") { selected = robot }
                    .tint(.blue)
            }
        }
        .navigationTitle("Saved Robots")
        .sheet(item: $selected) { robot in
            UpdateRobotView(vm: vm, robot: robot)
        }
    }
}