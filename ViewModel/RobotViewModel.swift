import Foundation
import Combine

class RobotViewModel: ObservableObject {
    @Published var robots: [Robot] = []
    private let service = FirebaseService()

    init() {
        service.fetch { self.robots = $0 }
    }

    func save(_ robot: Robot) { service.save(robot) }
    func delete(_ robot: Robot) { service.delete(robot) }
}