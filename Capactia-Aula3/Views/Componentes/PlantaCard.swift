//
//  PlantaCard.swift
//  Capactia-Aula3
//
//  Created by Ian Pacini on 25/06/25.
//

import SwiftUI

struct PlantaCard: View {
    @State var planta: PlantaModel
    
    var body: some View {
        ZStack(alignment: .bottom) {
            if let dadosDaImagem = planta.imagemData, let uiImage = UIImage(data: dadosDaImagem) {
                Image(uiImage: uiImage)
                    .resizable()
//                    .aspectRatio(contentMode: .fit)
            } else {
                Image(systemName: "tree")
                    .font(.largeTitle)
            }
            
            HStack {
                Text(planta.nome)
                
                Spacer()
                
                Button {
                    planta.estaRegado.toggle()
                } label: {
                    if planta.estaRegado {
                        Circle()
                            .foregroundStyle(Color.appAzulClaro)
                    } else {
                        Circle()
                            .stroke(lineWidth: 2)
                            .foregroundStyle(Color.appAzulClaro)
                    }
                }
                .frame(height: 44)
            }
            .padding(4)
            .background {
                Color.white
            }
        }
        .frame(width: 150, height: 200)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .padding(2)
        .background {
            Color.appVerde
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }
}

#Preview {
    PlantaCard(planta: PlantaModel(nome: "Araucaria",
                                   descricao: "Descricao da araucaria, planta do sul do brasil, muito grande, aproximadamente 1200 x 1600",
                                   estaRegado: false,
                                   dataPlantacao: Date.now))
}
