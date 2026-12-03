import SwiftUI
import Playgrounds


struct OptionName:Identifiable, Equatable {
    let id: UUID
    let name: String
    let image: String
    let colorText: Color
}
struct ContentView: View {
    
    //Arreglo de opciones 
    private let options:[OptionName] = [
        OptionName(id: UUID(), name: "Addy", image: "ButterflyAddy", colorText: Color(red: 0.16, green: 0.31, blue: 0.5)),
        OptionName(id: UUID(), name: "Sam", image: "FeatherSam", colorText: Color(red: 0.25, green: 0.18, blue: 0.38)),
    ]
    
    //Estado iniciaal
    @State private var currentSelection: OptionName? = nil
    @State private var inicialImage = "ButterflyFeather"
    
    private let fondoCrema = Color(red: 0.98, green: 0.96, blue: 0.93)
        private let botonOscuro = Color(red: 0.10, green: 0.09, blue: 0.08)
    
    var body: some View {
        ZStack{
            fondoCrema.ignoresSafeArea()
            VStack(spacing:24){
                HStack{
                    Circle()
                        .fill(.white)
                        .frame(width: 44, height: 44)
                        .overlay(Image(systemName: "chevron.left")
                            .foregroundColor(.black))
                
                    Spacer()
                    
                    Text("Choose your option")
                        .font(.subheadline.weight(.medium))
                        .foregroundColor(.black)
                    Spacer()
                    
                    Circle()
                        .fill(.white)
                        .frame(width: 44, height: 44)
                        .overlay(Image(systemName: "ellipsis")
                            .foregroundColor(.black))
                                       
                }.padding(.horizontal)
                //Titulo principal
                Text("Show the turn")
                    .font(.system(size:32,weight: .bold,design: .serif))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.black)
                    .padding(.horizontal)
                
                Image(currentSelection?.image ?? inicialImage)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 300)
                    .clipShape(RoundedRectangle(cornerRadius: 20,style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 24,style: .continuous)
                            .stroke(.black.opacity(0.2), lineWidth: 1)
                    )
                    .id(currentSelection?.id ?? UUID())
                    .transition(.asymmetric(insertion: .scale.combined(with: .opacity), removal: .opacity))
                
                //Nombre dinamico
                Text(currentSelection?.name ?? "E or S?")
                    .font(.system(size: 40,weight: .bold,design: .serif))
                    .italic()
                    .foregroundStyle(currentSelection?.colorText ?? .black)
                    .contentTransition(.numericText)
                
                Spacer()
                
                //Boton para generar
                Button(action:generateOption){
                    Text("Generate")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical,18)
                        
                }
                
            }
        }
    }
    
    private func generateOption(){
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
