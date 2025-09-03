import SwiftUI

struct Pokemon: Identifiable, Codable {
    let id: UUID
    var name: String 
    var encounters: Int
    var shinyRate: Int 
    
    init(id: UUID, name: String, encounters: Int, shinyRate: Int) {
        self.id = id
        self.name = name
        self.encounters = encounters
        self.shinyRate = shinyRate
    }
    init(name: String, shinyRate: Int = 4096){
        self.id = UUID()
        self.name = name
        self.encounters = 0
        self.shinyRate = shinyRate
    }
    
    mutating func increment() {
        encounters += 1
    }
    
    mutating func reset() {
        encounters = 0
    }
    
    func calculateShinyOdds() -> Bool {
        return Int.random(in: 1...shinyRate) == 1
    }
 }

