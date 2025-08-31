//
//  ContentView.swift
//  Grocery List
//
//  Created by Anderson Pereira Dos Santos on 31/08/25.
//

import SwiftUI
import SwiftData
import TipKit

struct ContentView: View {
    
    func addEssentialFoods() {
        modelContext.insert(Item(title: "Bakery & Bread", isCompleted: false))
        modelContext.insert(Item(title: "Meat & Seafood", isCompleted: true))
        modelContext.insert(Item(title: "Cereals", isCompleted: .random()))
        modelContext.insert(Item(title: "Pasta & Rice", isCompleted: .random()))
        modelContext.insert(Item(title: "Cheese & Egss", isCompleted: .random()))
    }
    
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    @State private var item: String = ""
    @FocusState private var isFocused: Bool
    let buttonTip = ButtonTip()
    
    func setupTips(){
        do{
            try Tips.resetDatastore()
            Tips.showAllTipsForTesting()
            try Tips.configure([
                .displayFrequency(.immediate)
            ])
        } catch {
            print("erro ao inicializar o tipkit \(error.localizedDescription)")
        }
    }
    
    init(){
        setupTips()
    }
    
    var body: some View {
        
        NavigationStack {
            List {
                ForEach(items) { item in
                    Text(item.title)
                        .font(.title.weight(.light))
                        .padding(.vertical, 2)
                        .foregroundStyle(item.isCompleted == false ? Color.primary : Color.accentColor)
                        .strikethrough(item.isCompleted)
                        .italic(item.isCompleted)
                        .swipeActions{
                            Button(role : .destructive){
                                withAnimation{
                                    modelContext.delete(item)
                                }
                            } label : {
                                Label ("Deletar", systemImage : "trash")
                            }
                        }
                        .swipeActions(edge: .leading ){
                            Button("Feito", systemImage: item.isCompleted == false ? "checkmark.circle" : "x.circle"){
                                item.isCompleted.toggle()
                            }
                            .tint(item.isCompleted == false ? .green : .accentColor)
                        }
                }
            }
            .navigationBarTitle("Lista de compras")
            .toolbar {
                if items.isEmpty {
                    ToolbarItem(placement: .topBarTrailing){
                        Button{
                            
                        } label: {
                            Image(systemName: "carrot")
                        }
                        .popoverTip(buttonTip)
                    }
                }
            }
            .overlay{
                if items.isEmpty {
                    ContentUnavailableView("Lista vazia", systemImage: "cart.circle", description: Text("Adicione alguns itens para a lista de compras"))
                }
            }
            .safeAreaInset( edge: .bottom){
                VStack(spacing: 12){
                    TextField("", text: $item)
                        .textFieldStyle(.plain)
                        .padding(12)
                        .background(.tertiary)
                        .cornerRadius(12)
                        .font(.title.weight(.light))
                        .focused($isFocused)
                    
                    Button {
                        guard !item.isEmpty else {
                            return
                        }
                        let newItem = Item(title: item, isCompleted: false)
                        modelContext.insert(newItem)
                        item = ""
                        isFocused = false
                    }label :{
                        Text("Salvar")
                            .font(.title2.weight(.medium))
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.roundedRectangle)
                    .controlSize(.extraLarge)
                }
                .padding()
                .background(.bar)
            }
        }
    }
}


#Preview("dados simples"){
    let sampleData: [Item] = [
        Item(title: "Bakery & Bread", isCompleted: false),
        Item(title: "Meat & Seafood", isCompleted: true),
        Item(title: "Cereals", isCompleted: .random()),
        Item(title: "Pasta & Rice", isCompleted: .random()),
        Item(title: "Cheese & Egss", isCompleted: .random())
    ]
    
    let container = try! ModelContainer(for: Item.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    
    for item in sampleData {
        container.mainContext.insert(item)
    }
    
    return ContentView()
        .modelContainer(container)
}

#Preview("Lista vazia") {
    ContentView()
        .modelContainer(for:Item.self, inMemory: true)
}
