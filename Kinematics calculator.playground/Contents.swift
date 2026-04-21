 import UIKit
 
print("Thanks for using CyberChaser's Kinematics calculator")
var timeInHours = 2
var initialPosition = 20
var speedMpH = 4
var accelerationMpH = 5
var x = initialPosition + speedMpH * timeInHours + accelerationMpH * timeInHours * timeInHours/2
 
 if x > 50 {
 print("Its too far, they're at around \(x) miles away.")
 }
 else if x < 50 && x > 1 {
    print("They're not that far, they're at around \(x) miles away.")
 }
 else {
    print("They Have barrly moved.")
    
 }
