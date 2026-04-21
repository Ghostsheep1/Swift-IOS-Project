import SwiftUI

struct ContentView: View {
    @State private var checkAmount = ""
    @State private var numberOfPeople = ""
    @State private var tipPercentage = 2
    @State private var redText = false
    
    let tipPercentages = [10, 15, 20, 25, 0]
    var grandTotal: Double{
        let tipSelection = Double(tipPercentages[tipPercentage])
        let orderAmount = Double(checkAmount) ?? 0
        let tipValue = orderAmount/100 * tipSelection
        let grandTotal = orderAmount + tipValue
        return grandTotal
        
    }
    var totalPerPerson: Double {
        let numberOfPeople1: Int = Int(numberOfPeople) ?? 0
        let pepleCount = Double(numberOfPeople1) +  2
        let tipSelection = Double(tipPercentages[tipPercentage])
        let orderAmount = Double(checkAmount) ?? 0
        let tipValue = orderAmount/100 * tipSelection
        let grandTotal = orderAmount + tipValue
        let amountPerPerson = grandTotal / pepleCount
        return amountPerPerson
        
    }
    
    var body: some View {
        NavigationView{
        Form{
            Section{
                TextField("Amount", text: $checkAmount).keyboardType(.decimalPad)
                TextField("Number of people", text: $numberOfPeople).keyboardType(.decimalPad)
      
                }
            Section(header: Text("How much tip do you wanna leave")){
                Picker("Tip Percentage", selection: $tipPercentage) {
                    ForEach(0 ..< tipPercentages.count) {
                        Text("\(self.tipPercentages[$0])%")
                }
                }
            .pickerStyle(SegmentedPickerStyle())
            }
            Section(header: Text("Grand total")) {
                Text("$\(grandTotal, specifier: "%.2f")")
            }
            
            Section(header: Text("Amount per person")){
            Text("$\(totalPerPerson, specifier: "%.2f" )")
            }
        }
        .navigationBarTitle("iSplit")
    }
        if tipPercentage == 4 {
            
        }
    }
}
    
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
