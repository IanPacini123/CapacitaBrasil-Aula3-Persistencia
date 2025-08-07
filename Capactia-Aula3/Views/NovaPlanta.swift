//
//  NovaPlanta.swift
//  Capactia-Aula3
//
//  Created by Ian Pacini on 25/06/25.
//

import SwiftUI
import PhotosUI

struct NovaPlanta: View {
    @Binding var listaPlantas: [PlantaModel]
    
    @State var nomeDaPlanta: String = ""
    @State var plantaRegada: Bool = false
    @State var descricaoPlanta: String = ""
    @State var dataPlantacao: Date = Date.now
    
    @State var imageSelection: PhotosPickerItem? = nil
    @State var imagemPlantaData: Data? = nil
    
    var body: some View {
        Form {
            Section {
                HStack {
                    Spacer()
                    
                    PhotosPicker(selection: $imageSelection,
                                 matching: .images,
                                 photoLibrary: .shared()) {
                        
                        if let imageData = imagemPlantaData, let uiImage = UIImage(data: imageData) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .frame(width: 200, height: 200)
                        } else {
                            IconePlanta()
                        }
                        
                    }
                    .onChange(of: imageSelection) {
                        Task {
                            if let data = try? await imageSelection?.loadTransferable(type: Data.self) {
                                imagemPlantaData = data
                            }
                        }
                    }
                                 
                    Spacer()
                }
            } header: {
                Text("Imagem da planta")
            }
            
            Section {
                TextField(text: $nomeDaPlanta, prompt: Text("Nome da planta")) {
                    Text("Nome da planta")
                }
            } header: {
                Text("Nome da planta:")
            }
            
            Section {
                Toggle(isOn: $plantaRegada) {
                    Text("Planta foi regada?")
                }
            } header: {
                Text("Sua planta foi regada?")
            }
            
            Section {
                DatePicker("Quando sua planta foi plantada?", selection: $dataPlantacao, displayedComponents: [.date])
                    .datePickerStyle(.compact)
            } header: {
                Text("Quando sua planta foi plantada?")
            }
            
            Section {
                TextField("Descricao da planta",
                          text: $descricaoPlanta,
                          axis: .vertical)
                .lineLimit(10, reservesSpace: true)
            } header: {
                Text("Descricao da planta:")
            }
            
            Button {
                let novaPlanta = PlantaModel(nome: nomeDaPlanta,
                                             descricao: descricaoPlanta,
                                             estaRegado: plantaRegada,
                                             imagemData: imagemPlantaData,
                                             dataPlantacao: dataPlantacao)
                
                listaPlantas.append(novaPlanta)
            } label: {
                RoundedRectangle(cornerRadius: 20)
                    .foregroundStyle(.appAzulEscuro)
                    .overlay {
                        Text("Nova planta")
                            .foregroundStyle(.white)
                    }
            }
        }
    }
}

#Preview {
    NovaPlanta(listaPlantas: .constant([]))
}

private struct IconePlanta: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .stroke(lineWidth: 8)
                .frame(width: 200, height: 200)
                .foregroundStyle(.appAzulEscuro)
            
            Image(systemName: "tree")
                .font(.system(size: 100))
                .bold()
                .foregroundStyle(.appVerde)
        }
    }
}
