import Foundation

struct LinhaOlhoVivoModel: Codable, Identifiable {
    let id: Int              // cl: Código identificador da linha
    let circular: Bool       // lc: Indica se a linha opera no modo circular
    let letreiro: String     // lt: Primeira parte do letreiro numérico
    let sentido: Int         // sl: Sentido (1: Principal -> Secundário, 2: Secundário -> Principal)
    let modo: Int            // tl: Tipo de linha (ex: 10 = Base)
    let terminalPrincipal: String // tp: Letreiro descritivo principal
    let terminalSecundario: String // ts: Letreiro descritivo secundário

    enum CodingKeys: String, CodingKey {
        case id = "cl"
        case circular = "lc"
        case letreiro = "lt"
        case sentido = "sl"
        case modo = "tl"
        case terminalPrincipal = "tp"
        case terminalSecundario = "ts"
    }
}





























//Anotacoes


/*
 Model
 
 import Foundation

 struct Linha: Codable, Identifiable {
     let id: Int              // cl: Código identificador da linha
     let circular: Bool       // lc: Indica se a linha opera no modo circular
     let letreiro: String     // lt: Primeira parte do letreiro numérico
     let sentido: Int         // sl: Sentido (1: Principal -> Secundário, 2: Secundário -> Principal)
     let modo: Int            // tl: Tipo de linha (ex: 10 = Base)
     let terminalPrincipal: String // tp: Letreiro descritivo principal
     let terminalSecundario: String // ts: Letreiro descritivo secundário

     enum CodingKeys: String, CodingKey {
         case id = "cl"
         case circular = "lc"
         case letreiro = "lt"
         case sentido = "sl"
         case modo = "tl"
         case terminalPrincipal = "tp"
         case terminalSecundario = "ts"
     }
 }

 
 
 
 //Service
 
 import Foundation

 enum APIError: Error {
     case urlInvalida
     case falhaAutenticacao
     case erroRequisicao
 }

 class OlhoVivoService {
     private let baseURL = "https://sptrans.com.br"
     private let token = "SEU_TOKEN_AQUI"
     private var estaAutenticado = false

     // 1. Autenticação obrigatória (gera o cookie de sessão)
     func autenticar() async throws {
         guard let url = URL(string: "\(baseURL)/Login/Autenticar?token=\(token)") else {
             throw APIError.urlInvalida
         }

         var request = URLRequest(url: url)
         request.httpMethod = "POST"

         let (data, _) = try await URLSession.shared.data(for: request)
         
         // A API retorna literalmente "true" ou "false" no corpo da resposta
         if let resposta = String(data: data, encoding: .utf8), resposta == "true" {
             estaAutenticado = true
         } else {
             throw APIError.falhaAutenticacao
         }
     }

     // 2. Busca de linhas por termo (ex: "8000" ou "Lapa")
     func buscarLinhas(termo: String) async throws -> [Linha] {
         if !estaAutenticado {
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

         return try JSONDecoder().decode([Linha].self, from: data)
     }
 }

 
 

 
 
 
 
 */
