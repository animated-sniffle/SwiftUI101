//
//  ContentView.swift
//  Counter App
//
//  Created by Vishnuvardhan Reddy on 19/07/2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var counter: Int = 0
    
    var body: some View {
        VStack(spacing: 40) {
            Text("\(counter)")
                .font(.system(size: 144))
                .fontWeight(.bold)
                .foregroundColor(.accentColor)
            HStack(spacing: 12) {
                Button("Increase"){
                    counter += 1
                }
                .buttonStyle(.borderedProminent)
                Button(role: .destructive, action: {counter = 0}){
                    Text("Reset")
                }
                .buttonStyle(.bordered)
                .disabled(counter == 0)
            }
        }
        .frame(alignment: .center)
        .frame(maxWidth: .infinity, maxHeight: .infinity) //Ensure min viewport dimensions for MacOS Apps
    }
}

#Preview {
    ContentView()
}
