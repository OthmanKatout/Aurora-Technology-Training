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
        
        for (id , title , completed) in todoArray{
            
            if (id > 10){
                break;
            }
            let mark = todo.completed ? "✅" : "❌"
            print("\(mark) \(todo.title)")
        }
    }catch{
        
        print("Something went wrong : \(error)")
    }
    
}
