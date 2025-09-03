import SwiftUI

struct ContentView: View {
    var viewModel: TrackerViewModel {
        @State private var newPokemonName: String = " " //user input
        @StateObject var viewModel = TrackerViewModel() // data model
        
        var body: some View {
            
    }
        VStack(spacing: 20) {
            //Title
            Text("Shiny Tracker")
                .font(.largeTitle)
                .bold()
            
        // Inpute field for a new pokemon
            
            HStack {
                TextField("Enter Pokemon name", text: $newPokemonName)
                    .textFieldStyle(RoundedBoardertextFieldStyle())
                    .padding(.horizontal)
                Button("Add"){
                    if !newPokemonName.isEmpty {
                        viewModel.addPokemon(name: newPokemonName)
                        newPokemonName = "" // clear text after adding
                    }
                }
                .buttonStyle(.borderedProminent)
            }
            
            // List of Pokemon being tracked
            List(viewModel.trackedPokemon) { pokemon in 
                HStack {
                    Text(pokemon.name)
                    Spacer()
                    Text("Encounters: \(pokemon.encounters)")
                }
        }
            .padding()
        }
    }
}
