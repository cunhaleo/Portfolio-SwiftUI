//
//  CheckoutView.swift
//  ProjectSwiftUI
//
//  Created by Leonardo Cunha on 23/09/25.
//

import SwiftUI

struct CheckoutView: View {
    @EnvironmentObject var order: Order
    
    private var paymentTypes: [String] = ["Cash", "Debit Card", "Credit Card"]
    @State private var paymentType = "Cash"
    
    @State private var useFidelityPoints: Bool = false
    @State private var fidelityID: String = ""
    
    @State private var alertIsPresented: Bool = false
    
    var tipAmount: [Int] = [10, 15, 20, 25, 0]
    @State var selectedTip: Int = 15
    
    var totalPrice: String {
        let totalOrder = Double(order.total)
        let tip = totalOrder * Double(selectedTip) / 100
        return (totalOrder + tip).formatted(.currency(code: "USD"))
    }
    
    var body: some View {
        Form {
            Section("How do you want to pay?") {
                Picker("Payment Method", selection: $paymentType) {
                    ForEach(paymentTypes, id: \.self) {
                        Text($0)
                    }
                }
                Toggle("Use Fidelity Points", isOn: $useFidelityPoints)
                if useFidelityPoints {
                    TextField("Fidelity ID", text: $fidelityID)
                        .keyboardType(.numberPad)
                }
            }

            Section("Add a tip?") {
                Picker("Select the amount of Tip", selection: $selectedTip) {
                    ForEach(tipAmount, id: \.self) {
                        Text("\($0)%")
                    }
                }
                .pickerStyle(.segmented)
            }
            
            Section("Confirmation") {
                HStack {
                    Text("Your total is: ")
                    Spacer()
                    Text(totalPrice)
                }
                
                Button("Confirm Order") {
                    alertIsPresented.toggle()
                }
            }
            
        }
        .navigationTitle("Checkout")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Thank You!", isPresented: $alertIsPresented) {
            // code
        } message: {
            Text("Your total was \(totalPrice).")
        }
    }

}

#Preview {
    CheckoutView()
        .environmentObject(Order())
}
