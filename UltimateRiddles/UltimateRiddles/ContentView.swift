//
//  ContentView.swift
//  UltimateRiddles
//
//  Created by Henrique Ribeiro on 9/23/20.
//

import SwiftUI

struct ContentView: View {
    
    @State private var Answers = ["clock", "comb", "darkness", "deck of cards", "door", "dozens", "few", "light", "map", "NOON", "piano", "silence", "stapler", "tongue", "towel"]
    @State private var level = 0
    @State private var playersAnswer = ""
    @State private var alertTitle = ""
    @State private var showLoseAlert = false
    @State private var showWinAlert = false
    @State private var alertMessage = ""
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color.blue,  Color.black]), startPoint: .top, endPoint: .bottom).ignoresSafeArea(.all)
            VStack{
                VStack(spacing: 30){
                    Text("Level \(level+1)")
                        .fontWeight(/*@START_MENU_TOKEN@*/.bold/*@END_MENU_TOKEN@*/)
                        .foregroundColor(.white)
                        .font(/*@START_MENU_TOKEN@*/.largeTitle/*@END_MENU_TOKEN@*/)
                        .multilineTextAlignment(/*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                        .padding()
                    Image(self.Answers[level])
                    TextField("Type your answer here.", text: $playersAnswer, onCommit: {
                            if playersAnswer == Answers[level] {
                                alertTitle = "Correct"
                                showWinAlert = true
                                playersAnswer = ""
                                if level == 14 {
                                    alertMessage = "congratulation!!! you finished the game"
                                } else {
                                    alertMessage = "Congratulations!!! You're now at level \(level + 2)"
                                }
                            } else {
                                alertTitle = "Wrong!!!"
                                showLoseAlert = true
                                switch level {
                                case 0:
                                    alertMessage = "It can measures time."
                                case 1:
                                    alertMessage = "It can fix your hair."
                                case 2:
                                    alertMessage = "Its what blind people see."
                                case 3:
                                    alertMessage = "You can do everything with it from magic to betting."
                                case 4:
                                    alertMessage = "If its opened, you can come in."
                                case 5:
                                    alertMessage = "Half of it is 6."
                                case 6:
                                    alertMessage = "It represents a very low number."
                                case 7:
                                    alertMessage = "Its very bright."
                                case 8:
                                    alertMessage = "It can lead you anywhere."
                                case 9:
                                    alertMessage = "Its in the middle of the day."
                                case 10:
                                    alertMessage = "It ussualy has 88 keys tied to strings"
                                case 11:
                                    alertMessage = "People dont like to hear that word."
                                case 12:
                                    alertMessage = "Office Depot hates their brand."
                                case 13:
                                    alertMessage = "It never leaves its house."
                                default:
                                    alertMessage = "Ussualy kept in a bathroom."
                                }
                        }
                    })
                        .textFieldStyle(RoundedBorderTextFieldStyle.init())
                        .frame(width: 400, height: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                    .autocapitalization(/*@START_MENU_TOKEN@*/.none/*@END_MENU_TOKEN@*/)
                            Spacer()
                        }
                    }
                    
                
            
            .alert(isPresented: $showWinAlert) {
                Alert(title: Text(alertTitle), message: Text(alertMessage), dismissButton: .default(Text("Continue")){
                    if level < 14 {
                        level += 1
                    }
                })
            }
            ZStack{
                Text(" ")
        .alert(isPresented: $showLoseAlert) {
            Alert(title: Text(alertTitle), message: Text(alertMessage), primaryButton: .default(Text("Retry")), secondaryButton: .default(Text("Skip question")){
                playersAnswer = ""
                if level < 14{
                    level += 1
                }
            })
            }
            }
            }
            
    }
        }


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
