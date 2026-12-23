import SwiftUI

struct RobotDetailView: View {
    let robot: Robot

    var body: some View {
        List {
            AsyncImage(url: URL(string: robot.img)) { image in
                image.resizable().scaledToFit()
            } placeholder: {
                ProgressView()
            }
            .frame(height: 250)

            Text("ID: \(String(robot.id))")
            Text("Name: \(robot.name)")
            Text("Model: \(robot.model)")
            Text("Weapon: \(robot.weapon)")
            Text("Paint Color: \(robot.paintColor)")
            Text("Image URL: \(robot.img)")
            Text("Series: \(robot.series)")
            Text("Power Level: \(robot.powerLevel)")
            Text("Personality: \(robot.personality)")
            Text("Module: \(robot.module)")
        }
        .navigationTitle(robot.name)
    }
}