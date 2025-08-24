//Each turn of the game the app will randomly pick either rock, paper, or scissors.
//Each turn the app will alternate between prompting the player to win or lose.
//The player must then tap the correct move to win or lose the game.
//If they are correct they score a point; otherwise they lose a point.
//The game ends after 10 questions, at which point their score is shown.
import SwiftUI

struct ButtonS: ViewModifier{
    func body(content: Content) -> some View {
        content
            .background(.gray)
            .foregroundStyle(.white)
            .font(.title)
            .clipShape(RoundedRectangle(cornerRadius: 5))
    }
}

extension View{
    func ChoiceButton() -> some View{
        modifier(ButtonS())
    }
}

struct ContentView: View {
    @State private var playerScore = 0
    @State private var botScore = 0
    @State private var drawScore = 0
    @State private var turnCount = 0
    @State private var botChoice = Int.random(in: 1...3)
    @State private var isReloadScore = false
    
    func rockPicked()-> Void{
        botChoice == 2 ? botScore+=1 : (botChoice == 3 ? playerScore += 1 : (drawScore+=1))
        checkGame()
    }
    
    func paperPicked()-> Void{
        botChoice == 3 ? botScore+=1 : (botChoice == 1 ? playerScore += 1 : (drawScore+=1))
        checkGame()

    }
    func scissorsPicked()-> Void{
        botChoice == 1 ? botScore+=1 : (botChoice == 2 ? playerScore += 1 : (drawScore+=1))
        checkGame()
    }
    
    func checkGame(){
        turnCount+=1
        turnCount == 10 ? isReloadScore.toggle() : (botChoice = Int.random(in: 1...3))
    }
    func resetGame(){
        turnCount = 0
        playerScore = 0
        botScore = 0
        drawScore = 0
        isReloadScore.toggle()
    }
    
    var body: some View {
        VStack{
            //  TODO: make a normal designs to Labels
            VStack {
                Spacer()
                Text("Rock, paper & scissors game")
                    .font(.title)
                Text("Pick your turn")
                    .font(.title2)
                    .padding([.top, .trailing], 1)
                
                // TODO: replace String to Images
                HStack{
                    Button("Rock", action: rockPicked)
                        .ChoiceButton()
                    Button("Paper", action: paperPicked)
                        .ChoiceButton()
                    Button("Scissors", action: scissorsPicked)
                        .ChoiceButton()
                }
                .padding(.top)
                Spacer()
                //  TODO: make a normal designs to Labels
                Text("Game score: ")
                    .font(.largeTitle)
                Text("Player \(playerScore):\(botScore) Bot")
                    .padding()
                    .font(.title2)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.yellow.gradient)
        .ignoresSafeArea()
        .alert("Game is over", isPresented: $isReloadScore) {
            Button("Start new game", action: resetGame)
        } message: {
            Text("Score: Player \(playerScore):\(botScore) Bot")
        }
    }
}
    #Preview {
        ContentView()
    }

