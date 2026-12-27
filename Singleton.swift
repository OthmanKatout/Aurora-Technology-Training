import Playgrounds
import Foundation

#Playground {

 
    @MainActor
    class CartManager{
        
        static let shared = CartManager()
        private(set) var items: [String] = []
        private(set) var total = 0.0
        private var realTotal = 0.0
        private let discountCode = "SWIFT10"
        
        private init(){}
        
        func addItem(name: String , price: Double){
            
            if(price <= 0){
                print("Wrong price")
            }
            else{
                items.append(name)
                total += price
                realTotal += price
            }
        }
        
        func applyDiscount(code : String){
            
            if(code == discountCode){
                total = (realTotal * 0.9)
            }
            else{
                print("this code is incorrect :(")
            }
        }
        
        func clear(){
            items.removeAll()
            total = 0.0
        }
    }
    
    
    print("App started")

    CartManager.shared.addItem(name: "Book", price: 20)
    CartManager.shared.addItem(name: "Pen", price: -5)

    let cart = CartManager.shared
    cart.addItem(name: "Bag", price: 80)

    print(CartManager.shared.items)
    print(CartManager.shared.total)

    cart.applyDiscount(code: "HELLO")
    cart.applyDiscount(code: "SWIFT10")
    print(CartManager.shared.total)

    cart.clear()
    print(CartManager.shared.items.count)
    
    
}





