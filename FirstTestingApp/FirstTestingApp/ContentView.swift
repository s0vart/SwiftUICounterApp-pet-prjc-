//
//  ContentView.swift
//  FirstTestingApp
//
//  Created by Mark Nevmerzhitskiy on 23.03.2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var isDarkMode = false
    @State private var counter: Int = 0
    
    var body: some View {
        VStack {
            
            Text("СЧЕТЧИК")
                .font(.largeTitle)
                .bold()
            
            Text("\(counter)")
                .font(.system(size: 80, weight: .bold))
                .foregroundColor(getNumberColor())
            
            HStack(spacing: 20) {
                Button(action: {
                    counter+=1
                }) {
                    CircleButton(systemName: "plus", color: .green)
                }
                
                Button(action: {
                  counter = 0
                }) {
                    CircleButton(systemName: "arrow.counterclockwise", color: .orange)
                }
                
                Button(action: {
                    counter-=1
                }) {
                    CircleButton(systemName: "minus", color: .red)
                }
                
                Button(action: {
                    counter*=2
                }) {
                    CircleButton(systemName: "star.fill", color: .indigo)
                }
            }
            
            Text(getHintText())
                .font(.headline)
                .foregroundColor(.secondary)
                .padding(.top, 20)
            
            Toggle("ligth/dark", isOn: $isDarkMode)
                .padding()
        }
        .padding()
    }
    
    private func getNumberColor() -> Color {
        if counter > 0 {
            return .green
        } else if counter < 0 {
            return .red
        } else {
            return .blue
        }
    }
    
    private func getHintText() -> String {
        switch counter {
        case 1...10:
            return "Отлично"
        case 20...:
            return "Рекорд"
        default:
            return "Жмяк жмяк"
        }
    }
    
    struct CircleButton: View {
        let systemName: String
        let color: Color
        
        var body: some View {
            ZStack {
                Circle()
                    .fill(color)
                    .frame(width: 60, height: 60)
                
                Image(systemName: systemName)
                    .font(.title2)
                    .foregroundColor(.white)
            }
        }
    }
}

#Preview {
    ContentView()
}
