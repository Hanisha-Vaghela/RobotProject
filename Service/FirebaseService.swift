import FirebaseFirestore

class FirebaseService {
    let db = Firestore.firestore()

    // add and update both use this
    func save(_ robot: Robot) {
        try? db.collection("robots").document("\(robot.id)").setData(from: robot)
    }

    func delete(_ robot: Robot) {
        db.collection("robots").document("\(robot.id)").delete()
    }

    func fetch(completion: @escaping ([Robot]) -> Void) {
        db.collection("robots").addSnapshotListener { snapshot, _ in
            let docs = snapshot?.documents ?? []
            completion(docs.compactMap { try? $0.data(as: Robot.self) })
        }
    }
}