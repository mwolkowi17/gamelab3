import SwiftUI

struct Fiszka: Identifiable {
    let id = UUID()
    let kategoria: String
    let pytanie: String
    let wzor: String
    let wskazowka: String
    
    func Losuj()->Int{
       return Int.random(in: 0...1)
    }
}
