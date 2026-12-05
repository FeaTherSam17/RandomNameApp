import SwiftUI
import Foundation

struct OptionName:Identifiable, Equatable {
    let id: UUID = UUID()
    let name: String
    let image: String
    let colorText: Color
}
struct ContentView: View {
    
    //Arreglo de opciones 
    private let options:[OptionName] = [
        OptionName(name: "Addy", image: "ButterflyAddy", colorText: Color(red: 0.16, green: 0.31, blue: 0.5)),
        OptionName(name: "Sam", image: "FeatherSam", colorText: Color(red: 0.25, green: 0.18, blue: 0.38)),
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
//                    Circle()
//                        .fill(.white)
//                        .frame(width: 44, height: 44)
//                        .overlay(Image(systemName: "chevron.left")
//                            .foregroundColor(.black))
                
                    Spacer()
                    
                    Text("Pick one")
                        
                        .font(.subheadline.weight(.medium))
                                .foregroundStyle(.black)
                                .frame(maxWidth: .infinity)
                                .padding(.horizontal)
                                .foregroundColor(.black)
                    Spacer()
//
//                    Circle()
//                        .fill(.white)
//                        .frame(width: 44, height: 44)
//                        .overlay(Image(systemName: "ellipsis")
//                            .foregroundColor(.black))
                                       
                }.padding(.horizontal)
                //Titulo principal
                Text("Show the turn")
                    .font(.system(size:32,weight: .bold,design: .serif))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.black)
                    .padding(.horizontal)
                Spacer()
                Image(currentSelection?.image ?? inicialImage)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 300)
                    .clipShape(RoundedRectangle(cornerRadius: 20,style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 24,style: .continuous)
                            .stroke(.black.opacity(0.2), lineWidth: 1)
                    )
                    .id(currentSelection?.id)
                    .transition(.asymmetric(insertion: .scale.combined(with: .opacity), removal: .opacity))
                
                //Nombre dinamico
                Text(currentSelection?.name ?? "E or S?")
                    .font(.system(size: 40,weight: .bold,design: .serif))
                    .italic()
                    .foregroundStyle(currentSelection?.colorText ?? .black)
                    .contentTransition(.numericText())
                
                Spacer()
                
                //Boton para reiniciar
                
                Button {
                    withAnimation(.easeInOut(duration: 0.25)) {
                        currentSelection = nil
                    }
                } label: {
                    Label("Restart", systemImage: "arrow.counterclockwise")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.black.opacity(0.65))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(.black.opacity(0.06))
                        .clipShape(Capsule())
                }
                .disabled(currentSelection == nil)
                .opacity(currentSelection == nil ? 0.35 : 1)
                
                
                //Boton para generar
                Button(action: generateOption){
                    Text("Generate")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical,18)
                        .background(botonOscuro)
                        .clipShape(RoundedRectangle(cornerRadius: 20,style: .continuous))
                        
                }
                .padding(.horizontal,24)
                .padding(.bottom,16)
                
            }
        }
    }
    
    private func generateOption() {
        guard let elegida = options.randomElement() else { return }

        withAnimation(.easeInOut(duration: 0.25)) {
            currentSelection = elegida
        }
    }
}

#Preview {
    ContentView()
}
