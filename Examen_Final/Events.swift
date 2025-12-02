import SwiftUI

struct EventosTabView: View {
    @Binding var tickets: [Event]
    @State private var selectedCity: String = "Ciudad de México"
    
    // Eventos creados por el usuario
    @State private var customEvents: [Event] = []
    
    // Control del formulario
    @State private var showingAddEventSheet: Bool = false
    
    // DATOS SEMILLA (solo CDMX, aprox 10 fiestas)
    private let eventsCDMX: [Event] = [
        Event(
            city: "Ciudad de México",
            name: "Rooftop Night Vibes",
            artist: "DJ Morpho",
            date: "28 Nov 2025",
            time: "22:00",
            location: "Roma Norte",
            price: "$350"
        ),
        Event(
            city: "Ciudad de México",
            name: "Reggaetón & Perreo Fest",
            artist: "Line Up Sorpresa",
            date: "29 Nov 2025",
            time: "21:00",
            location: "Foro Pegaso CDMX (transportación incluida)",
            price: "$780"
        ),
        Event(
            city: "Ciudad de México",
            name: "Indie Live Session",
            artist: "Los Neones",
            date: "29 Nov 2025",
            time: "20:30",
            location: "Condesa",
            price: "$420"
        ),
        Event(
            city: "Ciudad de México",
            name: "Techno Warehouse Party",
            artist: "DJ Antrum, VLK",
            date: "30 Nov 2025",
            time: "23:00",
            location: "Vallejo (bodega)",
            price: "$600"
        ),
        Event(
            city: "Ciudad de México",
            name: "Cumbia Under The Stars",
            artist: "Sonido Galaxia",
            date: "30 Nov 2025",
            time: "21:00",
            location: "Centro Histórico",
            price: "$250"
        ),
        Event(
            city: "Ciudad de México",
            name: "Fiesta Retro 90s",
            artist: "DJ Cassette",
            date: "01 Dic 2025",
            time: "22:00",
            location: "Zona Rosa",
            price: "$300"
        ),
        Event(
            city: "Ciudad de México",
            name: "Sunset Electronic Session",
            artist: "Live Set Colectivo",
            date: "01 Dic 2025",
            time: "18:00",
            location: "Terraza La Juárez",
            price: "$380"
        ),
        Event(
            city: "Ciudad de México",
            name: "Fiesta Salsa & Bachata",
            artist: "Orquesta Habana DF",
            date: "02 Dic 2025",
            time: "20:00",
            location: "Col. Del Valle",
            price: "$220"
        ),
        Event(
            city: "Ciudad de México",
            name: "Trap & Drill Night",
            artist: "Guests Locales",
            date: "02 Dic 2025",
            time: "22:30",
            location: "Doctores",
            price: "$450"
        ),
        Event(
            city: "Ciudad de México",
            name: "Open Air Party",
            artist: "Colectivo RAGuide Sounds",
            date: "03 Dic 2025",
            time: "16:00",
            location: "Bosque de Chapultepec",
            price: "Entrada libre"
        )
    ]
    
    // Combina semilla + eventos creados por el usuario
    private var allEvents: [Event] {
        eventsCDMX + customEvents
    }
    
    private var cities: [String] {
        Array(Set(allEvents.map { $0.city })).sorted()
    }
    
    private var filteredEvents: [Event] {
        allEvents.filter { $0.city == selectedCity }
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Fondo negro
                Color.black
                    .ignoresSafeArea()
                
                VStack(spacing: 16) {
                    if !cities.isEmpty {
                        Picker("Ciudad", selection: $selectedCity) {
                            ForEach(cities, id: \.self) { city in
                                Text(city)
                                    .tag(city)
                            }
                        }
                        .pickerStyle(.segmented)
                        .padding(.horizontal)
                        .padding(.top, 8)
                        .tint(.red) // color del segmento activo
                    }
                    
                    if filteredEvents.isEmpty {
                        Spacer()
                        VStack(spacing: 8) {
                            Image(systemName: "party.popper")
                                .font(.system(size: 40))
                                .foregroundColor(.red)
                            Text("No hay eventos para esta ciudad.")
                                .font(.headline)
                                .foregroundColor(.red)
                            Text("Pronto agregaremos más fiestas cerca de ti.")
                                .font(.subheadline)
                                .foregroundColor(.white)
                        }
                        Spacer()
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(filteredEvents) { event in
                                    EventCard(
                                        event: event,
                                        isReserved: tickets.contains(event),
                                        onToggleReserve: {
                                            toggleTicket(for: event)
                                        }
                                    )
                                }
                            }
                            .padding(.horizontal)
                            .padding(.vertical, 8)
                        }
                    }
                }
                .foregroundColor(.white) // texto base blanco
            }
            .navigationTitle("Eventos")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingAddEventSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .tint(.red) // icono en rojo
                    .accessibilityLabel("Agregar evento")
                }
            }
            .sheet(isPresented: $showingAddEventSheet) {
                NavigationStack {
                    AddEventView(
                        initialCity: selectedCity,
                        onSave: { newEvent in
                            addEvent(newEvent)
                            selectedCity = newEvent.city
                            showingAddEventSheet = false
                        },
                        onCancel: {
                            showingAddEventSheet = false
                        }
                    )
                    .preferredColorScheme(.dark) // asegura modo oscuro en el sheet
                }
            }
        }
        .preferredColorScheme(.dark) // fuerza tema oscuro en esta vista
    }
    
    // Función para alternar reserva
    private func toggleTicket(for event: Event) {
        if let index = tickets.firstIndex(of: event) {
            tickets.remove(at: index)
        } else {
            tickets.append(event)
        }
    }
    
    // Función para agregar un evento (usada por el formulario)
    private func addEvent(_ event: Event) {
        customEvents.append(event)
    }
}

// Card del evento
struct EventCard: View {
    let event: Event
    let isReserved: Bool
    let onToggleReserve: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                // Título en rojo
                Text(event.name)
                    .font(.headline)
                    .foregroundColor(.red)
                    .lineLimit(2)
                
                Spacer()
                
                Text(event.price)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
            }
            
            Text(event.artist)
                .font(.subheadline)
                .foregroundColor(.white)
            
            Label("\(event.date) • \(event.time)", systemImage: "clock")
                .font(.caption)
                .foregroundColor(.white)
            
            Label(event.location, systemImage: "mappin.and.ellipse")
                .font(.caption)
                .foregroundColor(.white)
            
            Divider()
                .background(Color.red)
                .padding(.vertical, 4)
            
            HStack {
                Button(action: onToggleReserve) {
                    HStack {
                        Image(systemName: isReserved ? "checkmark.circle.fill" : "ticket")
                        Text(isReserved ? "Reservado" : "Reservar entrada")
                    }
                    .font(.subheadline)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(
                        (isReserved ? Color.red : Color.clear)
                            .opacity(0.2)
                    )
                    .overlay(
                        Capsule()
                            .stroke(Color.red, lineWidth: 1)
                    )
                    .clipShape(Capsule())
                    .foregroundColor(.white)
                }
                
                Spacer()
                
                Button {
                    // Aquí podrías implementar compartir más adelante
                } label: {
                    Image(systemName: "square.and.arrow.up")
                        .font(.subheadline)
                        .foregroundColor(.red)
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.black.opacity(0.9))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.red.opacity(0.6), lineWidth: 1)
                )
        )
    }
}

// Formulario para agregar un evento
struct AddEventView: View {
    @State private var city: String
    @State private var name: String = ""
    @State private var artist: String = ""
    @State private var date: String = ""
    @State private var time: String = ""
    @State private var location: String = ""
    @State private var price: String = ""
    
    let onSave: (Event) -> Void
    let onCancel: () -> Void
    
    init(
        initialCity: String,
        onSave: @escaping (Event) -> Void,
        onCancel: @escaping () -> Void
    ) {
        _city = State(initialValue: initialCity)
        self.onSave = onSave
        self.onCancel = onCancel
    }
    
    /// Validación: todos los campos (excepto ciudad, que puede autocompletar CDMX)
    private var isFormValid: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !artist.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !date.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !time.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !location.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !price.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            Form {
                Section(
                    header: Text("Datos del evento")
                        .foregroundColor(.red)
                ) {
                    TextField("Ciudad", text: $city)
                        .foregroundColor(.white)
                    TextField("Nombre del evento", text: $name)
                        .foregroundColor(.white)
                    TextField("Artista / Line up", text: $artist)
                        .foregroundColor(.white)
                }
                
                Section(
                    header: Text("Fecha y hora")
                        .foregroundColor(.red)
                ) {
                    TextField("Fecha (ej. 05 Dic 2025)", text: $date)
                        .foregroundColor(.white)
                    TextField("Hora (ej. 22:00)", text: $time)
                        .foregroundColor(.white)
                }
                
                Section(
                    header: Text("Ubicación y precio")
                        .foregroundColor(.red)
                ) {
                    TextField("Ubicación (ej. Roma Norte)", text: $location)
                        .foregroundColor(.white)
                    TextField("Precio (ej. $400 o Entrada libre)", text: $price)
                        .foregroundColor(.white)
                }
            }
            .scrollContentBackground(.hidden) // quita el fondo gris del Form
        }
        .tint(.red)
        .navigationTitle("Nuevo evento")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancelar") {
                    onCancel()
                }
                .foregroundColor(.white)
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Guardar") {
                    guard isFormValid else { return }
                    
                    let newEvent = Event(
                        city: city.isEmpty ? "Ciudad de México" : city,
                        name: name,
                        artist: artist,
                        date: date,
                        time: time,
                        location: location,
                        price: price
                    )
                    onSave(newEvent)
                }
                .foregroundColor(isFormValid ? .red : .gray)
                .disabled(!isFormValid)
            }
        }
    }
}

#Preview {
    EventosTabView(tickets: .constant([]))
}
