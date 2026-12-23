import Foundation

struct Robot: Identifiable, Codable {
    var id: Int = Int.random(in: 1000...9999)
    var name: String = "Boltrix"
    var model: String = "BX-100"
    var weapon: String = "Laser"
    var paintColor: String = "Red"
    var img: String = "https://robohash.org/Boltrix.png?size=300x300"
    var series: String = "Alpha"
    var powerLevel: Int = 80
    var personality: String = "Friendly"
    var module: String = "Combat"
}