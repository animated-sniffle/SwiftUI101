//
//  ContentView.swift
//  Hello SwiftUI
//
//  Created by Vishnuvardhan Reddy on 19/07/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "hand.wave.fill")
                .font(.system(size:72))
                .foregroundStyle(.yellow)
            Text("Hello, SwiftUI")
                .font(.largeTitle)
                .bold()
            Text("My first iOS App")
                .font(.body)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    ContentView()
}
