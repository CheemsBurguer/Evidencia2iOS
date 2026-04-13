//
//  Evidencia1App.swift
//  Evidencia1
//
//  Created by Alumno on 09/02/26.
//

import SwiftUI
import UIKit

// MODELOS
struct ColorOption: Identifiable {
    let id = UUID()
    let nombre: String
    let color: Color
}

struct Tarea {
    var nombre: String
    var completada: Bool
}


@main
struct MultiActividadApp: App {
    var body: some Scene {
        WindowGroup {
            MenuPrincipalView()
        }
    }
}

// MENÚ PRINCIPAL
struct MenuPrincipalView: View {
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Selecciona una Actividad")) {
                    NavigationLink(destination: Actividad1View()) {
                        Label("Actividad 1: Perfil de Usuario", systemImage: "person.text.rectangle")
                    }
                    NavigationLink(destination: Actividad2Representable()) {
                        Label("Actividad 2: Interfaz y Sliders", systemImage: "slider.horizontal.3")
                    }
                    NavigationLink(destination: Actividad3View()) {
                        Label("Actividad 3: Juego de Colores", systemImage: "paintpalette.fill")
                    }
                    NavigationLink(destination: Actividad4Representable()) {
                        Label("Actividad 4: Lista de Tareas", systemImage: "checklist")
                    }
                }
            }
            .navigationTitle("Evidencia 1")
            .listStyle(InsetGroupedListStyle())
        }
    }
}

// ACTIVIDAD 1: PERFIL SIMPLE
struct Actividad1View: View {
    let name = "Pou", age = "20", favoriteColor = "Black"
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "globe").imageScale(.large).foregroundColor(.accentColor).font(.system(size: 50))
            Text("Hello, world!").font(.title)
            VStack {
                Text(name).font(.headline)
                Text("Edad: \(age)")
                Text("Color: \(favoriteColor)")
            }
            .padding().frame(maxWidth: .infinity).background(Color(.systemGray6)).cornerRadius(15)
        }
        .padding().navigationTitle("Perfil")
    }
}

// ACTIVIDAD 2: INTERFAZ GRAFICA SIMPLE
struct Actividad2Representable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> Act2ViewController { Act2ViewController() }
    func updateUIViewController(_ uiViewController: Act2ViewController, context: Context) {}
}

class Act2ViewController: UIViewController {
    let ageLabel = UILabel()
    let imageView = UIImageView()
    let ageSlider = UISlider()
    let opacitySlider = UISlider()
    let scrollView = UIScrollView()
    let contentView = UIView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
    }
    
    func setupUI() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        // Elementos
        imageView.image = UIImage(named: "confirmo")
        imageView.contentMode = .scaleAspectFit
        ageLabel.text = "20"; ageLabel.textAlignment = .center; ageLabel.font = .boldSystemFont(ofSize: 30)
        
        let btnColor = UIButton(type: .system); btnColor.setTitle("Cambiar Color BG", for: .normal)
        btnColor.addTarget(self, action: #selector(changeBG), for: .touchUpInside)
        
        let btnReset = UIButton(type: .system); btnReset.setTitle("Resetear", for: .normal)
        btnReset.addTarget(self, action: #selector(resetAll), for: .touchUpInside)
        
        ageSlider.minimumValue = 0; ageSlider.maximumValue = 100; ageSlider.value = 20
        ageSlider.addTarget(self, action: #selector(ageChanged), for: .valueChanged)
        
        opacitySlider.minimumValue = 0; opacitySlider.maximumValue = 1; opacitySlider.value = 1
        opacitySlider.addTarget(self, action: #selector(opacityChanged), for: .valueChanged)

        let stack = UIStackView(arrangedSubviews: [imageView, ageLabel, UILabel(text: "Edad"), ageSlider, UILabel(text: "Opacidad de Imagen"), opacitySlider, btnColor, btnReset])
        stack.axis = .vertical; stack.spacing = 20; stack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(stack)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            stack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 40),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40),
            imageView.heightAnchor.constraint(equalToConstant: 150)
        ])
    }
    
    @objc func changeBG() { view.backgroundColor = .random() }
    @objc func ageChanged() { ageLabel.text = "\(Int(ageSlider.value))" }
    @objc func opacityChanged() { imageView.alpha = CGFloat(opacitySlider.value) }
    @objc func resetAll() {
        view.backgroundColor = .systemBackground
        imageView.alpha = 1; ageSlider.value = 20; ageLabel.text = "20"; opacitySlider.value = 1
    }
}

//ACTIVIDAD 3: JUEGO DE COLORES
struct Actividad3View: View {
    let banco: [ColorOption] = [
        ColorOption(nombre: "ROJO", color: .red), ColorOption(nombre: "AZUL", color: .blue),
        ColorOption(nombre: "VERDE", color: .green), ColorOption(nombre: "NARANJA", color: .orange),
        ColorOption(nombre: "MORADO", color: .purple), ColorOption(nombre: "AMARILLO", color: .yellow),
        ColorOption(nombre: "NEGRO", color: .black), ColorOption(nombre: "CIAN", color: .cyan)
    ]
    
    @State private var botonesVisibles: [ColorOption] = []
    @State private var juegoIniciado = false
    @State private var juegoTerminado = false
    @State private var puntuacion = 0
    @State private var vidas = 3
    @State private var tiempoRestante: CGFloat = 1.0
    @State private var textoPalabra = ""
    @State private var colorTinta: Color = .black
    @State private var respuestaCorrecta = ""
    @State private var animEscala: CGFloat = 1.0
    @State private var animShake: CGFloat = 0

    let timer = Timer.publish(every: 0.05, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {
            if !juegoIniciado {
                VStack(spacing: 20) {
                    Text("🎨").font(.system(size: 80))
                    Text("Master de Colores").font(.largeTitle).fontWeight(.black)
                    Button("EMPEZAR") { iniciarJuego() }.buttonStyle(.borderedProminent).controlSize(.large)
                }
            } else if juegoTerminado {
                VStack(spacing: 20) {
                    Text("¡SE ACABÓ!").font(.largeTitle).foregroundColor(.red).bold()
                    Text("Puntos Finales: \(puntuacion)").font(.title)
                    Button("Jugar de nuevo") { iniciarJuego() }.buttonStyle(.borderedProminent)
                }
            } else {
                VStack {
                    HStack {
                        Text("Vidas: \(vidas)").foregroundColor(.red).bold()
                        Spacer()
                        Text("Puntos: \(puntuacion)").bold()
                    }.padding()
                    
                    ProgressView(value: tiempoRestante).accentColor(tiempoRestante > 0.3 ? .green : .red).padding(.horizontal)
                    
                    Spacer()
                    Text(textoPalabra)
                        .font(.system(size: 60, weight: .black))
                        .foregroundColor(colorTinta)
                        .scaleEffect(animEscala)
                        .offset(x: animShake)
                    Spacer()
                    
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                        ForEach(botonesVisibles) { opcion in
                            Button(action: { verificar(opcion) }) {
                                Text(opcion.nombre).bold().frame(maxWidth: .infinity).frame(height: 70)
                                    .background(Color(.systemGray6)).cornerRadius(15)
                            }
                        }
                    }.padding()
                }
            }
        }
        .onReceive(timer) { _ in gestionarTiempo() }
    }

    func iniciarJuego() {
        puntuacion = 0; vidas = 3; juegoTerminado = false; juegoIniciado = true; nuevaRonda()
    }
    
    func nuevaRonda() {
        tiempoRestante = 1.0
        let correcta = banco.randomElement()!
        colorTinta = correcta.color
        respuestaCorrecta = correcta.nombre
        textoPalabra = banco.randomElement()!.nombre
        botonesVisibles = ([correcta] + banco.filter({$0.id != correcta.id}).shuffled().prefix(3)).shuffled()
        
        withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) { animEscala = 1.3 }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            withAnimation { animEscala = 1.0 }
        }
    }
    
    func verificar(_ opcion: ColorOption) {
        if opcion.nombre == respuestaCorrecta {
            puntuacion += 10
            nuevaRonda()
        } else {
            fallar()
        }
    }
    
    func fallar() {
        withAnimation(.default) { animShake = 15 }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            animShake = 0
            vidas -= 1
            if vidas <= 0 {
                juegoTerminado = true
            } else {
                nuevaRonda()
            }
        }
    }
    
    func gestionarTiempo() {
        if juegoIniciado && !juegoTerminado {
            if tiempoRestante > 0 {
                tiempoRestante -= 0.007
            } else {
                fallar()
            }
        }
    }
}

// ACTIVIDAD 4: LISTA DE TAREAS
struct Actividad4Representable: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> Act4ViewController { Act4ViewController() }
    func updateUIViewController(_ uiViewController: Act4ViewController, context: Context) {}
}

class Act4ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    var items: [Tarea] = []
    let table = UITableView()
    let field = UITextField()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
    }
    
    func setupUI() {
        field.placeholder = "Escribe una tarea..."; field.borderStyle = .roundedRect
        let btn = UIButton(type: .system); btn.setTitle("Añadir", for: .normal)
        btn.addTarget(self, action: #selector(add), for: .touchUpInside)
        
        table.delegate = self; table.dataSource = self
        table.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        
        let header = UIStackView(arrangedSubviews: [field, btn])
        header.spacing = 10; header.translatesAutoresizingMaskIntoConstraints = false
        table.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(header); view.addSubview(table)
        
        NSLayoutConstraint.activate([
            header.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            header.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            header.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            table.topAnchor.constraint(equalTo: header.bottomAnchor, constant: 10),
            table.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            table.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            table.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    @objc func add() {
        if let t = field.text, !t.isEmpty {
            items.append(Tarea(nombre: t, completada: false))
            table.reloadData(); field.text = ""; view.endEditing(true)
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { items.count }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let item = items[indexPath.row]
        cell.textLabel?.text = item.nombre
        cell.accessoryType = item.completada ? .checkmark : .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        items[indexPath.row].completada.toggle(); tableView.reloadData()
    }
    
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            items.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .fade)
        }
    }
}

// Evidencia 2

// ACTIVIDAD 6: LOGIN
struct Act6LoginView: View {
    @State private var user = ""; @State private var pass = ""; @State private var isLogged = false
    var body: some View {
        VStack(spacing: 20) {
            if isLogged {
                Text("Bienvenido, \(user)").font(.title).bold()
                Button("Cerrar Sesión") { isLogged = false; user = ""; pass = "" }
            } else {
                Text("Login").font(.largeTitle).bold()
                TextField("Usuario", text: $user).textFieldStyle(.roundedBorder)
                SecureField("Password", text: $pass).textFieldStyle(.roundedBorder)
                Button("Entrar") {
                    if let u = Users(rawValue: user), u.password == pass { isLogged = true }
                }.buttonStyle(.borderedProminent)
            }
        }.padding()
    }
}

// ACTIVIDAD 7: CICLO DE VIDA
struct Act7CycleStartView: View {
    var body: some View {
        VStack {
            NavigationLink("Muestra el ciclo de vida", destination: Act7MiddleView())
                .buttonStyle(.borderedProminent)
        }.navigationTitle("Inicio")
    }
}

struct Act7MiddleView: View {
    @State private var eventNumber = 1
    @State private var eventText = "Nada ha ocurrido todavía"
    var body: some View {
        VStack {
            Text(eventText).padding()
            NavigationLink("Ir al final", destination: Text("Regresa y fíjate").navigationTitle("Final"))
                .buttonStyle(.bordered)
        }
        .onAppear { addEvent(from: "viewDidAppear") }
        .onDisappear { addEvent(from: "viewDidDisappear") }
    }
    func addEvent(from event: String) {
        eventText += "\nEvento \(eventNumber): \(event)"
        eventNumber += 1
    }
}

// ACTIVIDAD 8: PIZZA SHOP
struct Act8PizzaEntry: View {
    @StateObject var cart = CartModel()
    var body: some View {
        Act8PizzaMenuView().environmentObject(cart)
    }
}

struct Act8PizzaMenuView: View {
    @EnvironmentObject var cart: CartModel
    let pizzas = ["Margarita", "Pepperoni", "Vegetariana", "Hawaiana", "Personalizar pizza"]
    var body: some View {
        List(pizzas, id: \.self) { pizza in
            NavigationLink(pizza) {
                if pizza == "Personalizar pizza" {
                    Act8CustomView()
                } else {
                    Act8DetailView(name: pizza)
                }
            }
        }
        .navigationTitle("Pizza Menu")
        .toolbar {
            NavigationLink(destination: Act8CartView()) { Image(systemName: "cart.fill") }
        }
    }
}

struct Act8DetailView: View {
    var name: String
    @EnvironmentObject var cart: CartModel
    var body: some View {
        VStack {
            Text(name).font(.largeTitle)
            Button("Añadir al Carrito") { cart.addItem(name) }.buttonStyle(.borderedProminent)
        }
    }
}

struct Act8CustomView: View {
    @State private var extra = false
    @EnvironmentObject var cart: CartModel
    var body: some View {
        VStack {
            Toggle("Ingredientes Extra", isOn: $extra).padding()
            Button("Añadir al Carrito") { cart.addItem(extra ? "Personalizada + Extra" : "Personalizada") }
                .buttonStyle(.borderedProminent)
        }
    }
}

struct Act8CartView: View {
    @EnvironmentObject var cart: CartModel
    var body: some View {
        VStack {
            List(cart.items, id: \.self) { Text($0) }
            NavigationLink("Pagar", destination: Act8PaymentView()).buttonStyle(.borderedProminent).padding()
        }.navigationTitle("Carrito")
    }
}

struct Act8PaymentView: View {
    @State private var paid = false
    @EnvironmentObject var cart: CartModel
    var body: some View {
        VStack(spacing: 20) {
            if paid {
                Text("¡Pedido Confirmado!").font(.largeTitle).foregroundColor(.green)
            } else {
                TextField("Nombre", text: .constant("")).textFieldStyle(.roundedBorder)
                Button("Confirmar Pago") { paid = true; cart.items.removeAll() }.buttonStyle(.borderedProminent)
            }
        }.padding()
    }
}

// EXTENSIONES
extension UIColor {
    static func random() -> UIColor {
        UIColor(red: .random(in: 0...1), green: .random(in: 0...1), blue: .random(in: 0...1), alpha: 1)
    }
}
extension UILabel {
    convenience init(text: String) {
        self.init(); self.text = text; self.textAlignment = .center; self.font = .systemFont(ofSize: 14)
    }
}



