//
//  OrderView.swift
//  ProjectSwiftUI
//
//  Created by Leonardo Cunha on 22/09/25.
//

import SwiftUI

struct OrderView: View {
    @EnvironmentObject var order: Order
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(order.items) { item in
                        HStack {
                            Text(item.name).bold()
                            Spacer()
                            Text("$\(item.price)")
                        }
                    }
                    .onDelete(perform: deleteItem)
                }
                
                Section {
                    NavigationLink("Checkout") {
                        CheckoutView()
                    }
                }
                .disabled(order.items.isEmpty)
            }
            .navigationTitle("Order")
            .navigationBarTitleDisplayMode( .large )
            .toolbar{
                EditButton()
            }
        }
    }
    
    private func deleteItem(_ offsets: IndexSet) {
        order.items.remove(atOffsets: offsets)
    }
}

#Preview {
    OrderView()
        .environmentObject(Order())
}
