//
//  ContentView.swift
//  ShapeShuffle
//
//  Created by Chahat Jain on 21/06/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var shapes: [Shape] = [
            .rectangle,
            .square,
            .circle
        ]
    
    var body: some View {
        VStack {
            HStack(spacing: 16) {
                ForEach(shapes, id: \.self) {
                    shape in ShapeView(shape: shape)
                }
            }
            Spacer().frame(height: 16)
            Button("Shuffle") {
                shapes.shuffle()
            }.buttonStyle(.bordered)
        }
        .padding()
    }
}

enum Shape: Hashable {
    case rectangle
    case square
    case circle
}

struct ShapeView: View {
    let shape: Shape

    var body: some View {
        switch shape {

        case .rectangle:
            Rectangle()
                .frame(width: 100, height: 50)

        case .square:
            Rectangle()
                .frame(width: 50, height: 50)

        case .circle:
            Circle()
                .frame(width: 50, height: 50)
        }
    }
}

#Preview {
    ContentView()
}
