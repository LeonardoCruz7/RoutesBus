import Foundation

struct LinhaOlhoVivoModel: Codable, Identifiable {
    let id: Int              // cl: Código identificador da linha
    let circular: Bool       // lc: Indica se a linha opera no modo circular
    let letreiro: String     // lt: Primeira parte do letreiro numérico
    let sentido: Int         // sl: Sentido (1: Principal -> Secundário, 2: Secundário -> Principal)
    let modo: Int            // tl: Tipo de linha (ex: 10 = Base)
    let terminalPrincipal: String // tp: Letreiro descritivo principal
    let terminalSecundario: String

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


