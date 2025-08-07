//
//  PlantaModel.swift
//  Capactia-Aula3
//
//  Created by Ian Pacini on 25/06/25.
//

import Foundation

struct PlantaModel: Identifiable {
    var id: UUID = UUID()
    var nome: String
    var descricao: String
    var estaRegado: Bool
    var imagemData: Data?
    var dataPlantacao: Date
}


var listaPlantasGlobal = [PlantaModel(nome: "Araucaria",
                                      descricao: "Descricao da araucaria, planta do sul do brasil, muito grande, aproximadamente 1200 x 1600",
                                      estaRegado: false,
                                      dataPlantacao: Date.now),
                          PlantaModel(nome: "Araucaria",
                                                                descricao: "Descricao da araucaria, planta do sul do brasil, muito grande, aproximadamente 1200 x 1600",
                                                                estaRegado: false,
                                                                dataPlantacao: Date.now),
                          PlantaModel(nome: "Araucaria",
                                                                descricao: "Descricao da araucaria, planta do sul do brasil, muito grande, aproximadamente 1200 x 1600",
                                                                estaRegado: false,
                                                                dataPlantacao: Date.now)
]
