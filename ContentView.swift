import SwiftUI
import Playgrounds


struct OptionName:Identifiable, Equatable {
    let id: UUID
    let name: String
    let image: String
    let colorText: Color
}
struct ContentView: View {
    var body: some View {
        Text("Hello, world!")
            .padding()
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
