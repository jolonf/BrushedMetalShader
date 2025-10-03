//
//  ContentView.swift
//  BrushedMetalShader
//
//  Created by Jolon on 4/10/2025.
//

import SwiftUI

struct ContentView: View {
    
    @State private var highlightOffset: Double = 0.15
    @State private var highlightScale: Double = 0.03
    @State private var highlightStrength: Double = 1.0
    @State private var streakDensity: Double = 13.81
    @State private var streakStrength: Double = 0.58
    @State private var grainLength: Double = 18.01
    
    var body: some View {
        VStack {
            Text("Brushed Metal Shader")
                .font(.title2)
                .fontWeight(.semibold)
                .padding(.bottom, 20)
            
            Rectangle()
                .frame(width: 320, height: 120)
                .cornerRadius(12)
                .foregroundStyle(
                    ShaderLibrary.brushedMetalProcedural(
                        .float2(320, 120),
                        .float(streakDensity),
                        .float(highlightScale),
                        .float(streakStrength),
                        .float(highlightStrength),
                        .float(grainLength),
                        .float(highlightOffset)
                    )
                )
            
            VStack(spacing: 16) {
                VStack(alignment: .leading) {
                    Text("Highlight Offset: \(highlightOffset, specifier: "%.2f")")
                    Slider(value: $highlightOffset, in: -1.0...1.0)
                }

                VStack(alignment: .leading) {
                    Text("Highlight Scale: \(highlightScale, specifier: "%.3f")")
                    Slider(value: $highlightScale, in: 0.001...0.10)
                }
                
                VStack(alignment: .leading) {
                    Text("Highlight Strength: \(highlightStrength, specifier: "%.2f")")
                    Slider(value: $highlightStrength, in: 0.0...1.0)
                }

                VStack(alignment: .leading) {
                    Text("Streak Density: \(streakDensity, specifier: "%.2f")")
                    Slider(value: $streakDensity, in: 0.5...16.0)
                }
                
                VStack(alignment: .leading) {
                    Text("Streak Strength: \(streakStrength, specifier: "%.2f")")
                    Slider(value: $streakStrength, in: 0.0...1.0)
                }
                                
                VStack(alignment: .leading) {
                    Text("Grain Length: \(grainLength, specifier: "%.2f")")
                    Slider(value: $grainLength, in: 0.5...32.0)
                }
            }
            .padding(.top, 20)
            .padding(.bottom, 20)
            .frame(width: 320)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
