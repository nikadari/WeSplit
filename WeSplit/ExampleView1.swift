//
//  ExampleView1.swift
//  WeSplit
//
//  Created by Nika Dariani on 2025-02-09.
//

import SwiftUI

struct ExampleView1: View {
    @State private var tapCount = 0
    /*
     @State allows us to work around the limitation of structs: we know we can’t change their properties because structs are fixed, but @State allows that value to be stored separately by SwiftUI in a place that can be modified.
     */
    var body: some View {
        // Exmaple: Creating a form + NavBar
        NavigationStack {
            Form {
                Text("Item 1")
                Text("Item 2")
                Text("Item 1")

                Section {
                    Text("Item 1, Section A")
                }
            }
            .navigationTitle("Title")
            //.navigationBarTitleDisplayMode(.inline)
        }

        // Example: Program State
//        Button("Tap Count: \(tapCount)") {
//            tapCount += 1
//        }
    }
}

struct ExampleView_Previews: PreviewProvider {
    static var previews: some View {
        ExampleView1()
    }
}
