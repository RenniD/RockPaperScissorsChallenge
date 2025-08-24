//Each turn of the game the app will randomly pick either rock, paper, or scissors.
//Each turn the app will alternate between prompting the player to win or lose.
//The player must then tap the correct move to win or lose the game.
//If they are correct they score a point; otherwise they lose a point.
//The game ends after 10 questions, at which point their score is shown.
import SwiftUI

struct ContentView: View {
    @State private var playerScore = 0
    @State private var botScore = 0
    @State private var drawScore = 0
    @State private var turnCount = 0
    @State private var botChoice = Int.random(in: 1...3)
    @State private var isReloadScore = false
    
    let variants = ["Rock", "Paper", "Scissors"]
    
    func rockPicked()-> Void{
        botChoice == 2 ? botScore+=1 : (botChoice == 3 ? playerScore += 1 : (drawScore+=1))
        turnCount+=1
        checkGame()
    }
    func paperPicked()-> Void{
        botChoice == 3 ? botScore+=1 : (botChoice == 1 ? playerScore += 1 : (drawScore+=1))
        turnCount+=1
        checkGame()

    }
    func scissorsPicked()-> Void{
        botChoice == 1 ? botScore+=1 : (botChoice == 2 ? playerScore += 1 : (drawScore+=1))
        turnCount+=1
        checkGame()

    }
    
    func checkGame(){
        turnCount == 10 ? isReloadScore.toggle() : (botChoice = Int.random(in: 1...3))
    }
    

    
    var body: some View {
        VStack {
            Text("Rock, paper & scissors game")
            Text("Pick your turn")
            HStack{
                Button("Rock", action: rockPicked)
                Button("Paper", action: paperPicked)
                Button("Scissors", action: scissorsPicked)
            }
            Text("Game score: ")
            Text("Player \(playerScore):\(botScore) Bot")
            
        }
        .padding()
        .alert("Game is over", isPresented: $isReloadScore) {
            Button("Start new game") {
                turnCount = 0
                playerScore = 0
                botScore = 0
                drawScore = 0
                isReloadScore.toggle()
            }
        } message: {
            Text("Score: Player \(playerScore):\(botScore) Bot")
        }
    }
}
    #Preview {
        ContentView()
    }

