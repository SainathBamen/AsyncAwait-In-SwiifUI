//
//  DelayExampleButtonAsyncAwait.swift
//  Async Await
//
//  Created by Sainath bamen on 13/09/25.
//

import SwiftUI

struct DelayExampleButtonAsyncAwait: View {
    @State private var message: String = "Press The Button."
    var body: some View {
        VStack(spacing: 20){
            Text(message)
                .font(.largeTitle)
                .padding()
            
            Button("Press For Async Task..."){
                Task{
                    await asyncAwaitWithDelayExecution()
                }
            }
            .buttonStyle(.borderedProminent)
            
        
        }
        .padding()
        
    }
    
    func asyncAwaitWithDelayExecution() async{
        message = "Starting The Task..."
        print("Starting The Task.")
        
        try? await Task.sleep(nanoseconds: 5_000_000_000)
        
        message = "After 5 Seconds..."
        print("After 5 Seconds...")
        
    }
}
#Preview{
    DelayExampleButtonAsyncAwait()
    
}


//import SwiftUI
//
//struct AwaitUITaskExample: View {
//    @State private var message: String = "Press the button 👇"
//    
//    var body: some View {
//        VStack(spacing: 20) {
//            Text(message)
//                .font(.title)
//                .padding()
//            
//            Button("Run Async Task") {
//                Task {
//                    message = "Step 1"
//                    print("Step 1")
//                    
//                    await doWork()
//                    
//                    message = "Step 3"
//                    print("Step 3")
//                }
//            }
//            .buttonStyle(.borderedProminent)
//        }
//        .padding()
//    }
//    
//    func doWork() async {
//        try? await Task.sleep(nanoseconds: 2_000_000_000) // 2 sec
//        message = "Step 2"
//        print("Step 2")
//    }
//}
//
//#Preview{
//    AwaitUITaskExample()
//}
