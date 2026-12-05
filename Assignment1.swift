import Playgrounds
import Foundation



#Playground {
    
    
    var schoolName = "Birzeit School"
    var studentName = "Ahmad"
    var studentAge = 20
    var studentGrade = 85.5
    
    print("Welcome to \(schoolName) ! ")
    print("Student: \(studentName)")
    print("Age: \(studentAge)")
    print("Grade: \(studentGrade)")
    
    // ------------------------------------------------------------------------- Tasks 1
    var studentNames = ["Othman" , "Rami" , "Abu Safat" , "Tala" , "Shadi" , "Raghad" , "Suhaib"]
    var mapGrades = ["Othman" : 89 , "Rami" : 88 , "Abu Safat" : 84.2 , "Tala" : 91 , "Shadi" : 91.5, "Raghad" : 91.45 , "Suhaib" : 0.5]
    var subjectNames = Set<String>()
    subjectNames.insert("Data Structure")
    subjectNames.insert("Machine Learning")
    subjectNames.insert("Physics2")
    
    // Array
    for i in studentNames{
        print(i)
    }
    
    // map
    for i in mapGrades{
        print(i)
    }
    
    // set
    for i in subjectNames{
        print(i)
    }
    
    // ------------------------------------------------------------------------- Tasks 2
    
    var pass = "Passed"
    var fail = "Failed"
    
    for i in studentNames{
        print("Student Name : \(i)  ||  Grade : \(mapGrades[i]!)  || Result : \( (mapGrades[i]!) >= 50 ? pass : fail)")
    }
    
    // ------------------------------------------------------------------------- Tasks 3
    
    var student = Student(name : "Othman" , age : 21.2 , grades : [90 , 88 , 91 , 85])
    var person = Person ("Othman" , 20.1)
    
    for i in studentNames{
        print(i.isLongName())
    }
    
    
}

func calculateAverage(_ grades: [Int]) -> Double{
    
    var sum = 0
    for i in grades{
        sum += i
    }
    
    return (Double(sum) / Double(grades.count))
    
}

func getResult(_ grade : Double) -> String{
    
    return (grade >= 50 ? "Passed" : "Faild")
}

func printStudentInfo(_ name : String , _ age : Double , _ grade : Double){
    print("Name : \(name) || Age : \(age) || grade : \(grade)")
}
// ------------------------------------------------------------------------- Tasks 4


enum PerformanceLevel {
    
    case excellent , good , average , poor
    
    static func determine(_ grade : Double) -> PerformanceLevel{
        
        switch grade{
        case 90...:
            return .excellent
        case 80..<90:
            return .good
        case 50...80:
            return .average
        default:
            return .poor
        }
    }
    
}

// ------------------------------------------------------------------------- Tasks 5


struct Student : Displayable{
    
    var name = ""
    var age = 0.0
    var grades : [Int]
    
    var averageGrade : Double {
        var sum = 0
        
        if(grades.isEmpty){
            return 0.0
        }
        
        for i in grades{
            sum += i
        }
        return (Double(sum) / Double(grades.count))
    }
    
    func displayInfo(){
        print("Student Name : \(name)  || Student age : \(age)  || Student grades : \(grades)")
    }
    
    
}


class Person{
    
    var name = ""
    var age = 0.0
    
    init(_ name : String , _ age : Double){
        self.name = name
        self.age = age
    }
    
    func introduce(){
        print("Hi i'am \(name) \nI'am \(age) Years old !!")
    }
    
}

// ------------------------------------------------------------------------- Tasks 6


class Teacher : Person , Displayable{
    
    var subject = ""
    
    init(_ name : String , _ age : Double , _ subject : String){
        self.subject = subject
        super.init(name , age)
    }
    override func introduce() {
        print("Hi i'am \(name) \nI'am \(age) Years old !!\n And my subject is : \(subject)")
    }
    func displayInfo(){
        print("Teacher name : \(name)  || Teacher age : \(age)  || Teacher subject : \(subject)")
    }
    
}

// ------------------------------------------------------------------------- Tasks 7

extension String{
    func isLongName() -> Bool{
        return (self.count > 10)
    }
}

// ------------------------------------------------------------------------- Tasks 8

protocol Displayable{
    func displayInfo()
}

// ------------------------------------------------------------------------- Tasks 9
