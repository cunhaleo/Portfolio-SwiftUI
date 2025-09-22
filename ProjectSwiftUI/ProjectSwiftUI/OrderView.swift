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
                }
                .navigationTitle(Text("Order"))
                
                Section {
                    NavigationLink("Checkout") {
                        Text("Checkout")
                    }
                }
            }
        }
    }
}

#Preview {
    OrderView()
        .environmentObject(Order())
}
