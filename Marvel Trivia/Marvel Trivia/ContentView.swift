//
//  ContentView.swift
//  Marvel Trivia
//
//  Created by Henrique Ribeiro on 10/2/20.
//

import SwiftUI

struct ContentView: View {
    @State private var question = ["What year was civil war released?","What major event took place in Captain America The First Avenger?", "Who was the winter solider?", "Where Did Iron man create his Mark 1 Suit?","What is Captain America shield made of?","Who was the first Ant Man?", "What is the real name of Logan (not Hugh Jackman the actual actor)?","What is Laura’s codename?","What is the quote that Iron man said to his daughter?", "How many arrows does Hawkye carry?", "What color is Hawkye’s costume in the comics?", "What is Peter Quill code name?", "How many Infinity Stones are there?","Loki is god of what?", "In what film did Nick Fury lose his eye?", "What infinity stone did Loki have in the Avengers 1?", "Who is Captain America love interest?", "What is Tony Stark’s Daughter name?", "Where do the avengers go to eat after the attack on new york?", "What is the accord from civil war called?","What is Deadpool team called?", "What is Thor’s Axe Called?", "What is the name of thor’s hammer?","Who played Spider man in the MCU?","Who is QuickSilver father in FOX universe?","Who is the first mutant?","Where is Black Panther from?","What kind of spirt is the Ghost Rider?","What infinity stone did Proffereser hulk go and get?","Who died in order to get the soul stone?","Did Ant Man survive the snap?","Who went back to return the infinity stones?","Who destroyed Thor’s hammer?", "Who had the power stone first?","Who is Peter Quill Father?","What villain eats planets?","Is thanos Gamora Real Father?","Who causes Ragnarok?", "Which Avenger has sadly passed away this year?", "What Race is Captain Marvel?","What kind of cancer did Peter Quill Mom die from?","Who knew the soul stone location?", "Who is the guardian of the soul stone?","What is the latest marvel movie?"]
    
    @State private var Answers = ["2016", "ww2", "bucky", "cave", "vibranium", "hank pym", "james", "x-23", "i love you 3000", "36", "purple", "star-lord", "6", "mishchef", "captain marvel", "mind stone", "peggy", "morgan", "shawarma", "sokovia accord", "x-force", "stormbreaker", "mjolnir", "tom holland", "magneto", "apocalypse", "wakanda", "spirit of vengeance", "time", "natasha", "yes", "captain america", "hela", "ronan", "ego", "galactus", "no", "sultur", "black panther", "kree", "brain", "gamora", "red skull", "spiderman"]
    
    @State private var number = Int.random(in: 0...43)
    @State private var level = 0
    @State private var playersAnswer = ""
    @State private var alertTitle = ""
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var dismissText = ""
    
    var body: some View {
        ZStack{
            LinearGradient(gradient: Gradient(colors: [Color.red,  Color.black]), startPoint: .top, endPoint: .bottom).ignoresSafeArea(.all)
            VStack{
                VStack(spacing: 20){
                    Text("Level \(level+1)")
                        .fontWeight(/*@START_MENU_TOKEN@*/.bold/*@END_MENU_TOKEN@*/)
                        .foregroundColor(.white)
                        .font(/*@START_MENU_TOKEN@*/.largeTitle/*@END_MENU_TOKEN@*/)
                        .multilineTextAlignment(/*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                        .padding()
                    Text(question[number])
                        .fontWeight(/*@START_MENU_TOKEN@*/.bold/*@END_MENU_TOKEN@*/)
                        .foregroundColor(.white)
                        .font(.title)
                        .multilineTextAlignment(/*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                        .padding()
                    Image(Answers[number])
                    TextField("Type your answer here.", text: $playersAnswer, onCommit: {
                        if playersAnswer.lowercased() == Answers[number].lowercased() {
                                alertTitle = "Correct"
                                showAlert = true
                                playersAnswer = ""
                                number = Int.random(in: 0...44)
                                level += 1
                                playersAnswer = ""
                                dismissText = "Continue"
                                if level == 44 {
                                    alertMessage = "congratulation!!! you finished the game"
                                } else {
                                    alertMessage = "Congratulations!!! You're now at level \(level + 1)"
                                }
                            } else {
                                alertTitle = "Wrong!!!"
                                showAlert = true
                                alertMessage = "Try again next time."
                                number = Int.random(in: 0...44)
                                level = 0
                                playersAnswer = ""
                                dismissText = "Restart game"
                        }
                    })
                        
                        .textFieldStyle(RoundedBorderTextFieldStyle.init())
                        .frame(width: 400, height: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                    .autocapitalization(/*@START_MENU_TOKEN@*/.none/*@END_MENU_TOKEN@*/)
                            Spacer()
                        }
                    }
                    
                
            
            .alert(isPresented: $showAlert) {
                Alert(title: Text(alertTitle), message: Text(alertMessage), dismissButton: .default(Text(dismissText)){
                    playersAnswer = ""
                })
            }
            }
            
    }
        }


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
