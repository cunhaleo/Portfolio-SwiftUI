//
//  CheckoutView.swift
//  ProjectSwiftUI
//
//  Created by Leonardo Cunha on 23/09/25.
//

import SwiftUI

struct CheckoutView: View {
    @EnvironmentObject var order: Order
    
    var paymentTypes: [String] = ["Cash", "Debit Card", "Credit Card"]
    @State var paymentType = "Cash"
    @State var useFidelityPoints: Bool = false
    @State var fidelityID: String = ""
    var tipAmount: [Int] = [10, 15, 20, 25, 0]
    @State var selectedTip: Int = 15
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
            .navigationTitle("Checkout")
            .navigationBarTitleDisplayMode(.inline)
            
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
                    Text("$\(order.total)")
                }
                
                Button("Confirm Order") {
                    
                }
            }
        }
    }
    
}

#Preview {
    CheckoutView()
        .environmentObject(Order())
}
