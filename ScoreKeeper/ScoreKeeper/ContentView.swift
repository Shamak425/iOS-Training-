import SwiftUI

struct ContentView: View {
    
    
//    @State private var players: [String] = ["Elisha","Andre","Jasmine"]
//    @State private var scores: [Int] = [0,0,0]
    
    //Instead of declaring we are using out state model Player
    @State private var players: [Player] = [
        Player(name: "Elisha", score: 0),
        Player(name: "Andre", score: 0),
        Player(name: "Jasmine", score: 0)
    ]
    
    
    var body: some View {
        VStack(alignment: .leading) {
            
            Text("Score Keeper")
                .font(.title)
                .bold()
                .padding(.bottom)
            
            Grid{
                GridRow{
                    Text("Player")
                        .gridColumnAlignment(.leading)
                    Text("Score")
                }
                .font(.headline)
                
                ForEach($players){ $players in
                    GridRow{
                        TextField("Name",text: $players.name)
                        Text("\(players.score)")
                        Stepper("\(players.score)",value: $players.score)
                            .labelsHidden()
                    }
                    
                }
            }
            .padding(.vertical)

//            ForEach($players){ $player in
//                TextField("Name", text: $player.name)
//                Stepper("\(player.score)",value: $player.score)
//            }
            
            Button("Add Player", systemImage: "plus"){
                players.append(Player(name: "", score: 0))
            }
            Spacer()
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
