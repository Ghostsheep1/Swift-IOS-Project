import SwiftUI

struct ContentView: View {
    
    @State private var images = ["Rock", "Paper", "Scissor"]
    
    @State private var gamesMove = Int.random(in: 0...2)
    @State private var showingScore = false
    @State private var scoreTitle = ""
    @State private var score = 0
    
    
    var body: some View {
  ZStack{
    LinearGradient(gradient: Gradient(colors:[ .blue, .purple, .red, .pink]), startPoint: .top, endPoint: .bottom)
                        .edgesIgnoringSafeArea(.all)
                    
                    VStack(spacing: 20) {
                    VStack{
                    Text("Rock, Paper, Scisors, Shoot...")
                        .foregroundColor(.white)
                        .font(.title)
                        .fontWeight(.black)
                        }
                        
                    ForEach(0..<3) { number in
                    Button(action: {
                        self.buttonTapped(number)
                        
                            }) {
                            Image(self.images[number])
                                .renderingMode(.original)
                                .clipShape(Capsule())
                                .overlay(Capsule().stroke(Color.black, lineWidth: 1))
                                .shadow(color: .black, radius: 2)
                        }
                                Text(self.images[number])
                                    .foregroundColor(.white)
                        }
                        Text("Score: \(self.score)")
                        .foregroundColor(.yellow)
                        .font(.title)
                        .fontWeight(.black)
                        Spacer()
                    }
                }
                .alert(isPresented: $showingScore) {
                    Alert(title: Text(scoreTitle), message: Text("Your score is \(score)"), dismissButton: .default(Text("Continue")){
                        self.askQuestion()
                        })
                }
            }
            func buttonTapped(_ number: Int) {
                if gamesMove == 1 && number == 1{
                    scoreTitle = "Tie"
                }else if gamesMove == 0 && number == 0{
                    scoreTitle = "Tie"
                }else if gamesMove == 2 && number == 2 {
                    scoreTitle = "Tie"
                } else if gamesMove == 2 && number == 0{
                    scoreTitle = "You WON!!! Computer played \(images[gamesMove]), you played \(images[number])"
                    score += 1
                    } else if gamesMove == 0 && number == 1{
                    scoreTitle = "You WON!!! Computer played \(images[gamesMove]), you played \(images[number])"
                    score += 1
                } else if gamesMove == 1 && number == 2{
                    scoreTitle = "You WON!!! Computer played \(images[gamesMove]), you played \(images[number])"
                    score += 1
                    }else{
                    scoreTitle = "You LOST!!! Computer played \(images[gamesMove]), you played \(images[number])"
                    score -= 1
                }
                showingScore = true
            }
            func askQuestion() {
                gamesMove = Int.random(in: 0...2)
            }
        }

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
