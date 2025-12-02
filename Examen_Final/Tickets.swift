import SwiftUI

struct TicketsTabView: View {
    let tickets: [Event]
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Fondo negro
                Color.black
                    .ignoresSafeArea()
                
                Group {
                    if tickets.isEmpty {
                        VStack(spacing: 12) {
                            Image(systemName: "ticket")
                                .font(.system(size: 40))
                                .foregroundColor(.red)
                            
                            Text("Aún no tienes entradas")
                                .font(.headline)
                                .foregroundColor(.red)
                            
                            Text("Cuando reserves una fiesta aparecerá aquí.")
                                .font(.subheadline)
                                .foregroundColor(.white)
                        }
                    } else {
                        List {
                            ForEach(tickets) { event in
                                VStack(alignment: .leading, spacing: 4) {
                                    // Título en rojo
                                    Text(event.name)
                                        .font(.headline)
                                        .foregroundColor(.red)
                                    
                                    Text(event.artist)
                                        .font(.subheadline)
                                        .foregroundColor(.white)
                                    
                                    HStack(spacing: 12) {
                                        Label("\(event.date) • \(event.time)", systemImage: "clock")
                                            .font(.caption)
                                        
                                        Label(event.location, systemImage: "mappin.and.ellipse")
                                            .font(.caption)
                                    }
                                    .foregroundColor(.white.opacity(0.8))
                                }
                                .padding(.vertical, 4)
                                .listRowBackground(Color.black) // fondo de cada celda
                            }
                        }
                        .listStyle(.insetGrouped)
                        .scrollContentBackground(.hidden) // quita fondo gris del List
                    }
                }
            }
            .navigationTitle("Mis entradas")
            .toolbarBackground(Color.black, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
        .tint(.red)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    TicketsTabView(tickets: [])
}
