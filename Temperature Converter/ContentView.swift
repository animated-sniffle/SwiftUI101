//
//  ContentView.swift
//  Temperature Converter
//
//  Created by Vishnuvardhan Reddy on 19/07/2026.
//

import SwiftUI

struct TemperatureConverter {
    static func celsiusToFahrenheit(_ celsius: Double) -> Double {
        return celsius * 9/5 + 32
    }
    
    static func fahrenheitToCelsius(_ fahrenheit: Double) -> Double {
        return (fahrenheit - 32) * 5/9
    }
}

struct ContentView: View {
    @State private var celcius: Double = 0
    var body: some View {
        VStack {
            Spacer()
            CelsiusDisplayView(celsius: $celcius)
                .padding(.bottom, 64)
            FahrenheitDisplayView(celsius: $celcius)
            Spacer()
            Divider()
                .padding(.bottom)
            HStack{
                Image(systemName: "info.circle")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                Text("Can you figure out how you could calculate ºC from ºF?")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
    
}


struct CelsiusDisplayView: View {
    
    @Binding var celsius: Double
    
    var body: some View {
        VStack{
            Text("Enter the temperature in ºC")
                .foregroundStyle(.secondary)
            VStack{
                TextField(
                    "",
                    value: $celsius,
                    format: .number.precision(.fractionLength(0...2))
                )
                .textFieldStyle(.plain)
                .font(.system(size: 72))
                .multilineTextAlignment(.center)
                #if os(iOS)
                .keyboardType(.decimalPad)
                #endif
                .background(
                    Capsule()
                        .fill(.thinMaterial)
                )
                .overlay(
                    Capsule()
                        .stroke(.primary.opacity(0.3), lineWidth: 1)
                )
                HStack{
                    Button(action: {
                        celsius += 0.5
                    }) {
                        Image(systemName: "plus.rectangle.fill")
                            .font(.system(size:36))
                            .foregroundStyle(.green)
                    }
                    
                    Button(action: {
                        celsius -= 0.5
                    }) {
                        Image(systemName: "minus.rectangle.fill")
                            .font(.system(size:36))
                            .foregroundStyle(.red)
                    }
                }
            }
        }
        .modifier(CardModifier())
    }
}

struct FahrenheitDisplayView: View {
    @Binding var celsius: Double
    private var fahrenheitBinding: Binding<Double> {
        Binding(
            get: {
                celsius * 9 / 5 + 32
            },
            set: { newValue in
                celsius = (newValue - 32) * 5 / 9
            }
        )
    }

    var body: some View {
        VStack {
            Text("Temperature in ºF")
                .font(Font.body.bold())
                .foregroundStyle(.secondary)
            TextField(
                "",
                value: fahrenheitBinding,
                format: .number.precision(.fractionLength(0...2))
            )
            .font(.system(size: 72))
            .fontWeight(.bold)
            .monospacedDigit()
            .multilineTextAlignment(.center)
        }
        .modifier(CardModifier())
    }
    
}

struct CardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 24).fill(.ultraThinMaterial))
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(.thinMaterial)
            )
    }
}

#Preview {
    ContentView()
}
