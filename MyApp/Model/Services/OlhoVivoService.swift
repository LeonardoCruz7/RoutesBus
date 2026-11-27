//
//  LinhaBusaoService.swift
//  MyApp
//
//  Created by Leonardo Cruz on 27/11/26.
//

import SwiftUI

import Foundation

///Declaração de erros de requisição
enum APIError: Error {
    case urlInvalida
    case falhaAutenticacao
    case erroRequisicao
}

class OlhoVivoService {
    private let baseURL = "https://sptrans.com.br"
    private let token = "0150c9a54a15dad7e7cfd8bb18e62400e680a035a2154e88a934a0ec121de94e"
    private var isAutenticado = false
    

    func autenticar() async throws {
        guard let url = URL(string: "\(baseURL)/Login/Autenticar?token=\(token)") else {
            throw APIError.urlInvalida
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"

        let (data, _) = try await URLSession.shared.data(for: request)
        
        if let resposta = String(data: data, encoding: .utf8), resposta == "true" {
            isAutenticado = true
        } else {
            throw APIError.falhaAutenticacao
        }
    }

    
    func buscarLinhas(termo: String) async throws -> [LinhaOlhoVivoModel] {  //(8000-1 Lapa)
        if !isAutenticado {
            try await autenticar()
        }

        guard let termoCodificado = termo.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "\(baseURL)/Linha/Buscar?termosBusca=\(termoCodificado)") else {
            throw APIError.urlInvalida
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw APIError.erroRequisicao
        }

        return try JSONDecoder().decode([LinhaOlhoVivoModel].self, from: data)
    }
}





