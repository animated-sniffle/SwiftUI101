//
//  ContentView.swift
//  Tip Calculator
//
//  Created by Vishnuvardhan Reddy on 20/07/2026.
//

import SwiftUI

enum TipPercentage: Double, CaseIterable, Identifiable {
    var id: Self {
        self
    }
    
    var displayText: String {
        "\(Int(self.rawValue))%"
    }
    case five = 5.0
    case ten = 10.0
    case fifteen = 15.0
    case twenty = 20.0
}

struct IntegerStepper: View {
    @Binding var value: Int
    var body: some View {
        HStack {
            Button(action: {
                withAnimation(.easeIn) {
                    value += 1
                }
            }) {
                Image(systemName: "plus.square.fill")
            }
            Text("\(value)")
                .font(.body)
                .fontWeight(.bold)
                .monospacedDigit()
                .foregroundStyle(.primary)
                .contentTransition(.numericText())
            Button(action: {
                withAnimation(.easeOut) {
                    value = max(1, value - 1)
                }
            }) {
                Image(systemName: "minus.square.fill")
            }.disabled(value <= 1)
        }
    }
}

struct ContentView: View {
    
    @State private var billAmount: Double = 0
    @State private var numberOfPeople: Int = 1
    @State private var selectedTip: TipPercentage = .ten
    
    private var tipAmount: Double {
        (selectedTip.rawValue / 100) * billAmount
    }
    
    private var totalAmount: Double {
        billAmount * (1 + (selectedTip.rawValue / 100))
    }
    
    private var amountPerPerson: Double {
        totalAmount / Double(numberOfPeople)
    }
    
    var body: some View {
        VStack(spacing: 30) {
            BillInputView(billAmount: $billAmount)
            TipSelectorView(tipPercentage: $selectedTip)
            PeopleSelectorView(numberOfPeople: $numberOfPeople)
            SummaryView(
                tipAmount: tipAmount,
                totalAmount: totalAmount,
                amountPerPerson: amountPerPerson
            )
        }
        .padding()
    }
}

struct BillInputView: View {
    
    @Binding var billAmount: Double
    
    var body: some View {
        VStack{
            Text("Enter the Bill Amount")
                .font(.body)
                .fontWeight(.bold)
                .foregroundStyle(.secondary)
            TextField(
                "",
                value: $billAmount,
                format: .currency(code: "GBP"),
            )
            .multilineTextAlignment(.center)
            .font(.system(size: 32, weight: .bold))
            .monospacedDigit()
        }
        .frame(
            maxWidth: .infinity,
            alignment: .leading
        )
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .circular))
    }
}

struct TipSelectorView: View {
    @Binding var tipPercentage: TipPercentage
    
    var body: some View {
        
        VStack {
            HStack{
                Text("Select Tip Percentage")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fontWeight(.bold)
                Button(action: {}){
                    Image(systemName: "info.circle")
                }.help("Tip goes directly to staff")
            }
            Picker("Tip Percentage", selection: $tipPercentage) {
                ForEach(TipPercentage.allCases) {
                    Text($0.displayText)
                        .tag($0)
                }
            }.pickerStyle(.segmented)
        }
    }
}

struct PeopleSelectorView: View {
    @Binding var numberOfPeople: Int
    
    var body: some View {
        HStack {
            Text("Number of People:")
                .font(.body)
                .fontWeight(.bold)
                .foregroundStyle(.secondary)
            IntegerStepper(value: $numberOfPeople)
        }
    }
}

struct SummaryView: View {
    let tipAmount: Double
    let totalAmount: Double
    let amountPerPerson: Double
    
    var body: some View {
        VStack {
            Divider()
            HStack {
                Text("Each Person Pays:")
                    .font(.body)
                    .fontWeight(.bold)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                Spacer()
                Text("\(amountPerPerson, format: .currency(code: "GBP"))")
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.leading)
            }
            HStack {
                Text("Included Tip:")
                    .font(.body)
                    .fontWeight(.bold)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                Spacer()
                Text("\(tipAmount, format: .currency(code: "GBP"))")
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.leading)
            }
            VStack{
                Divider()
                Text("Total Bill")
                    .font(.title2)
                    .fontWeight(.bold)
                Text("\(totalAmount, format: .currency(code: "GBP"))")
                    .font(.title)
                    .fontWeight(.bold)
                Button(action: {}){
                    HStack{
                        Image(systemName: "square.and.arrow.up")
                        Text("Share Bill")
                    }.fontWeight(.bold)
                }
                .buttonStyle(.borderedProminent)
                .padding(.top)
            }
        }
    }
    
}

#Preview {
    ContentView()
}
