import Playgrounds
import Foundation

#Playground {

 
    protocol Payment{
        func pay(amount: Double)
    }
    
    class Card: Payment{
        
        func pay(amount: Double){
            
            print("I will pay \(amount * 0.8)")
        }
    }
    
    class Cash: Payment{
        
        func pay(amount: Double){
            
            print("I will pay \(amount * 0.9)")
        }
    }
    
    class ApplePay: Payment{
        
        func pay(amount: Double){
            
            print("I will pay \(amount)")
        }
    }
    
    enum PaymentType{
        
        case Card, Cash, ApplePay
    }
    
    
    class PaymentFactory{
        
        static func makePayment(type: PaymentType) -> Payment{
            
            switch type{
            case .ApplePay: return ApplePay()
            case .Card: return Card()
            case .Cash: return Cash()
            }
        }
    }
    
    
    let types: [PaymentType] = [.Card, .Cash, .ApplePay]

    for type in types {
        let payment = PaymentFactory.makePayment(type: type)
        payment.pay(amount: 100)
    }
    
}





