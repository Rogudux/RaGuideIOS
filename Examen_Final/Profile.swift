import SwiftUI

struct UserProfile {
    var name: String
    var username: String
    var email: String
    var pastEventsCount: Int
}

struct ProfileTabView: View {
    // Datos semilla de perfil
    @State private var profile = UserProfile(
        name: "Diego Rojas",
        username: "@diego_raguide",
        email: "diego@gmail.com",
        pastEventsCount: 10
    )
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Fondo negro
                Color.black
                    .ignoresSafeArea()
                
                Form {
                    // MI PERFIL
                    Section(
                        header: Text("Mi perfil")
                            .foregroundColor(.red)
                    ) {
                        HStack(spacing: 16) {
                            ZStack {
                                Circle()
                                    .fill(Color.red.opacity(0.3))
                                    .frame(width: 60, height: 60)
                                Text(String(profile.name.prefix(1)))
                                    .font(.title)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                            }
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(profile.name)
                                    .font(.headline)
                                    .foregroundColor(.red)
                                
                                Text(profile.username)
                                    .font(.subheadline)
                                    .foregroundColor(.white)
                                
                                Text(profile.email)
                                    .font(.footnote)
                                    .foregroundColor(.white.opacity(0.8))
                            }
                        }
                        .listRowBackground(Color.black)
                    }
                    
                    // ACTIVIDAD
                    Section(
                        header: Text("Actividad")
                            .foregroundColor(.red)
                    ) {
                        HStack {
                            Label("Eventos asistidos", systemImage: "calendar.badge.checkmark")
                                .foregroundColor(.white)
                            Spacer()
                            Text("\(profile.pastEventsCount)")
                                .foregroundColor(.white.opacity(0.8))
                        }
                        .listRowBackground(Color.black)
                        
                        NavigationLink {
                            PreviousEventsView()
                        } label: {
                            Label("Ver eventos anteriores", systemImage: "clock.arrow.circlepath")
                                .foregroundColor(.white)
                        }
                        .listRowBackground(Color.black)
                    }
                    
                    // HERRAMIENTAS
                    Section(
                        header: Text("Herramientas")
                            .foregroundColor(.red)
                    ) {
                        HStack {
                            Label("Escanear música", systemImage: "waveform.and.magnifyingglass")
                                .foregroundColor(.white)
                            Spacer()
                            Text("Próximamente")
                                .font(.footnote)
                                .foregroundColor(.white.opacity(0.7))
                        }
                        .listRowBackground(Color.black)
                        
                        HStack {
                            Label("Calendario de eventos", systemImage: "calendar")
                                .foregroundColor(.white)
                            Spacer()
                            Text("Próximamente")
                                .font(.footnote)
                                .foregroundColor(.white.opacity(0.7))
                        }
                        .listRowBackground(Color.black)
                    }
                    
                    // CERRAR SESIÓN
                    Section {
                        Button(role: .destructive) {
                            // Aquí pondrías la lógica de cerrar sesión
                        } label: {
                            HStack {
                                Image(systemName: "rectangle.portrait.and.arrow.right")
                                Text("Cerrar sesión")
                            }
                        }
                        .listRowBackground(Color.black)
                    }
                }
                .scrollContentBackground(.hidden) // quita fondo gris del Form
            }
            .navigationTitle("Perfil")
            .toolbarBackground(Color.black, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
        .tint(.red)
        .preferredColorScheme(.dark)
    }
}

// Vista interna para "Eventos anteriores"
struct PreviousEventsView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                List {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Rooftop Night Vibes – Roma Norte")
                            .foregroundColor(.red)
                        Text("Noche electrónica en rooftop con DJ Morpho.")
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                    .listRowBackground(Color.black)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Cumbia Under The Stars – Centro")
                            .foregroundColor(.red)
                        Text("Cumbia al aire libre en el Centro Histórico.")
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                    .listRowBackground(Color.black)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Sunset Electronic Session – Juárez")
                            .foregroundColor(.red)
                        Text("Atardecer con live sets en terraza.")
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                    .listRowBackground(Color.black)
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Eventos anteriores")
            .toolbarBackground(Color.black, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
        .tint(.red)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ProfileTabView()
}
