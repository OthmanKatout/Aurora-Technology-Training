import Playgrounds
import Foundation

#Playground {

        
    struct Todo : Decodable{
        
        var id = 0
        var title = ""
        var completed = false
    }
    
    func fetchTodos () async throw -> [Todo]{
        
    var url = "https://jsonplaceholder.typicode.com/todos"
    let (data , responce) = try await URLSession.shared.data(from: url)
    let todoArray = try JSONDecoder().decode([Todo].self, from: data)
    return todoArray
    }
    
    do{
        
        let todoArray = try await fetchTodos()
    }catch{
        
        print("Some problem have occured, sorry for that ...")
    }
    
   
    
    
    
}
