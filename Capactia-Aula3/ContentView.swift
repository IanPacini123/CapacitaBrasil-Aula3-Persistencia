//
//  ContentView.swift
//  Capactia-Aula3
//
//  Created by Ian Pacini on 25/06/25.
//

import SwiftUI

struct ContentView: View {
    @State var listaPlantas: [PlantaModel] = listaPlantasGlobal
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: [.init(), .init()]) {
                    ForEach(listaPlantas) { planta in
                        PlantaCard(planta: planta)
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("PlantAPP")
                        .font(.title)
                        .bold()
                        .foregroundStyle(.appVerde)
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        NovaPlanta(listaPlantas: $listaPlantas)
                    } label: {
                        Image(systemName: "plus")
                            .bold()
                            .foregroundStyle(.appVerde)
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
