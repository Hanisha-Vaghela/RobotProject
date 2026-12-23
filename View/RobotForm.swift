import SwiftUI

struct RobotForm: View {
    @Binding var robot: Robot

    var body: some View {
        TextField("Name", text: $robot.name)
        TextField("Model", text: $robot.model)
        TextField("Weapon", text: $robot.weapon)
        TextField("Paint Color", text: $robot.paintColor)
        TextField("Image URL", text: $robot.img)
        TextField("Series", text: $robot.series)
        Stepper("Power Level: \(robot.powerLevel)", value: $robot.powerLevel, in: 1...100)
        TextField("Personality", text: $robot.personality)
        TextField("Module", text: $robot.module)
    }
}