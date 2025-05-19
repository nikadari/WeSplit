//
//  ExampleView2.swift
//  WeSplit
//
//  Created by Nika Dariani on 2025-05-04.
//

import SwiftUI

struct ExampleView2: View {
    @State private var name = ""
    let students = ["Taneen", "Negin", "Nika"]
    @State private var student = "Taneen"
    
    var body: some View {
        Form {
            // Example: Binding to user interface control
            TextField("Enter your name", text: $name) //$ indicates two way binding - we are reading and writing to this value
            Text("Your name is \(name)")
            
            // Example: Creating views in a loop
            ForEach(0..<5) { number in //number is passed in to use inside our closure
                Text("Row \(number)")
            }
            
            ForEach(0..<5) {
                Text("Row with shorthand \($0)")
            }

            // Example: using ForEach with Picker
            Picker("Pick your student", selection: $student) {
                ForEach(students, id: \.self) {
                    Text($0)
                }
            }
            
            /*
             The students array doesn’t need to be marked with @State because it’s a constant; it isn’t going to change.
             The selectedStudent property starts with the value “Harry” but can change, which is why it’s marked with @State.
             The Picker has a label, “Select your student”, which tells users what it does and also provides something descriptive for screen readers to read aloud.
             The Picker has a two-way binding to selectedStudent, which means it will start showing a selection of “Harry” but update the property when the user selects something else.
             Inside the ForEach we loop over all the students.
             For each student we create one text view, showing that student’s name.
             The only confusing part in there is this: ForEach(students, id: \.self). That loops over the students array so we can create a text view for each one, but the id: \.self part is important. This exists because SwiftUI needs to be able to identify every view on the screen uniquely, so it can detect when things change.
             -- The string value of each student is the only thing in our simple array that uniquely differentiates each value so we use \.self
             */
        }
    }
}

struct ExampleView2_Previews: PreviewProvider {
    static var previews: some View {
        ExampleView2()
    }
}
