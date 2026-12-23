import SwiftUI

struct HomeScreenView: View {
    @StateObject var vm = RobotViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                NavigationLink("Add a New Robot") { AddRobotView(vm: vm) }
                NavigationLink("View All Saved Robots") { SavedRobotView(vm: vm) }
            }
            .buttonStyle(.borderedProminent)
            .navigationTitle("Home")
        }
    }
}