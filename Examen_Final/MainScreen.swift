import SwiftUI

// Modelo compartido entre tabs
struct Event: Identifiable, Equatable {
    let id = UUID()
    let city: String
    let name: String
    let artist: String
    let date: String
    let time: String
    let location: String
    let price: String
}

struct MainTabView: View {
    // Estado compartido: lo que el usuario ha reservado
    @State private var tickets: [Event] = []
    
    var body: some View {
        
        ZStack{
            Color.black
                .ignoresSafeArea()
            TabView {
                // TAB 1: Eventos
                EventosTabView(tickets: $tickets)
                    .tabItem {
                        Label("Eventos", systemImage: "sparkles")
                    }
                
                // TAB 2: Mis entradas
                TicketsTabView(tickets: tickets)
                    .tabItem {
                        Label("Mis entradas", systemImage: "ticket.fill")
                    }
                
                // TAB 3: Perfil
                ProfileTabView()
                    .tabItem {
                        Label("Perfil", systemImage: "person.crop.circle")
                    }
            }.tint(.red)
        }.preferredColorScheme(.dark)
            
    }
}

#Preview {
    MainTabView()
}

