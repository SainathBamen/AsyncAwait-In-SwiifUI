//
//  AnimationWithAsyncAwait.swift
//  Async Await
//
//  Created by Sainath bamen on 27/02/25.
//


import SwiftUI

struct AnimationWithAsyncAwait: View {
    @State private var isAnimating = false

    var body: some View {
        VStack(spacing: 20) {
            Circle()
                .frame(width: 100, height: 100)
                .foregroundColor(isAnimating ? .blue : .red)
                .animation(.easeInOut(duration: 1), value: isAnimating)

            Button("Animate") {
                Task {
                    await animateCircle()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }

    private func animateCircle() async {
        isAnimating = true
        try? await Task.sleep(nanoseconds: 1_000_000_000) // wait for One Second.
        isAnimating = false
    }
}

#Preview {
    AnimationWithAsyncAwait()
}
