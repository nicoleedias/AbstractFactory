
//Abstract Factory

import UIKit

// fabrica abstrata
protocol MakeFactory {
    func createBlush(color: BlushColor) -> Blush
    func createGloss(shade: String) -> Gloss
    func createMask(type: String) -> Mask
}


// tipos de blush
enum BlushColor {
    case rosa
    case pessego
    case laranja
}
//produtos abstratos
protocol Blush { var name: String { get } }
protocol Gloss { var name: String { get } }
protocol Mask  { var name: String { get } }

//produtos concretos
struct DiorBlush: Blush{
    var name: String
}
struct DiorGloss: Gloss{
    var name: String
}

struct DiorMask: Mask{
    var name: String
}

struct FentyBlush: Blush{
    var name: String
}
struct FentyGloss: Gloss{
    var name: String
}

struct FentyMask: Mask{
    var name: String
}

// fabrica concreta Dior
struct DiorFactory: MakeFactory {

    func createBlush(color: BlushColor) -> Blush {
            switch color {
            case .rosa:
                // retorna o produto concreto
                return DiorBlush(name: "Blush Dior Rosa")
            case .pessego:
                return DiorBlush(name: "Blush Dior Pêssego")
            case .laranja:
                return DiorBlush(name: "Blush Dior Laranja")
            }
        }
            func createGloss(shade: String = "pink") -> Gloss{
             return DiorGloss(name: "Gloss Dior \(shade)")
            }
            func createMask(type: String = "volume") -> Mask{
                return DiorMask(name: "Mask Dior \(type)")
            }
        
       
    }

//fabrica concreta Fenty Beauty
struct FentyFactory: MakeFactory {
    
    func createBlush(color: BlushColor) -> Blush {
        switch color {
        case .rosa:
            // retorna o produto concreto
            return FentyBlush(name: "Blush Fenty Beauty Rosa")
        case .pessego:
            return FentyBlush(name: "Blush Fenty Beauty Pêssego")
        case .laranja:
            return FentyBlush(name: "Blush Fenty Beauty Laranja")
        }
    }
    
    func createGloss(shade: String = "nude") -> Gloss{
        return DiorGloss(name: "Gloss Fenty Beauty \(shade)")
    
    }
    
    func createMask(type: String) ->  Mask {
        return FentyMask(name: "Mask Fenty Beauty \(type)")
    }
}
//instancia das fabricas concretas
let diorFactory = DiorFactory()
let fentyFactory = FentyFactory()

//criando produtos concretos
let meuBlushDior = diorFactory.createBlush(color: .rosa)
let meuGlossFenty = fentyFactory.createGloss(shade: "pink")
let minhaMaskDior = diorFactory.createMask(type: "volume")

print("Lista de compras:")
print(meuBlushDior.name)
print(meuGlossFenty.name)
print(minhaMaskDior.name)









