//
//  DelayExampleAsyncAwait.swift
//  Async Await
//
//  Created by Sainath bamen on 13/09/25.
//

import SwiftUI

//Delay Example With Async Await.
struct DelayExampleAsyncAwait: View {
    var body: some View {
        Text("Check Console.")
            .onAppear{
                Task{
                    //This line appears immediatly after view appears.
                    print("Starting The Task.")
                    
                    //This line added delay execution of 2 seconds.
                    try await Task.sleep(nanoseconds: 2_000_000_000)
                    
                    //This line will be executed after 2 seconds when view appears.
                    print("After 2 Seconds.")
                }
            }
    }
}

#Preview {
    DelayExampleAsyncAwait()
}
