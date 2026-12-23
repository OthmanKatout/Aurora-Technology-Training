import Playgrounds
import Foundation

#Playground {

        
    struct Todo : Decodable{
        
        var id = 0
        var title = ""
        var completed = false
    }
    
    @MainActor
    func fetchTodos (url : String) async throws -> [Todo]{
      
        if let Url = URL(string : url){
            let (data , responce) = try await URLSession.shared.data(from: Url)
            let todoArray = try JSONDecoder().decode([Todo].self, from: data)
            return todoArray
        }
        else{
            throw URLError(.badURL)
        }
    }
    
    do{
        
        let todoArray = try await fetchTodos(url : "https://jsonplaceholder.typicode.com/todos")
        
        for todo in todoArray{
            
            if (todo.id > 10){
                break;
            }
            let mark = todo.completed ? "✅" : "❌"
            print("\(mark) \(todo.title)")
        }
    }catch{
        
        print("Something went wrong : \(error)")
    }
    
}
