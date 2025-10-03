import UIKit

//var greeting = "Hello, playground"
//// base class is the very first class Person
//class Person {
//    let name: String
//    
//    init(name: String) {
//        self.name = name
//    }
//    func sayHello() {
//        print("Hello, there!")
//    }
//}
//
//let person = Person(name: "John")
//print(person.name)
//person.sayHello()

//// Base class & superclass
//class Vehicle {
//    func move(){
//        print( "Moving foward")
//    }
//}
//// Subclass
//class Car: Vehicle {
//    func honk() {
//        print("Beep Beep!")
//    }
//}
//
//let myCar = Car()
//// inheritance
//myCar.move()
//myCar.honk()
//
//// base and super class
//class Animal {
//    func breathe() { }
//    }
//// sub class and superclass
//    class Mammal: Animal {
//        func walk() { }
//    }
//// sub class
//       class Dog: Mammal {
//           func bark() { }
//    }
//    


//class LightBulb {
//    var isOn: Bool
//    
//    init(isOn: Bool) {
//        self.isOn = isOn
//    }
//    func toggle() {
//        isOn = !isOn
//        print("LightBlub is now \(isOn ? ",ON," : ",OFF")")
//    }
//}
//
//let bulb = LightBulb(isOn: false)
//print("Inital state: \(bulb.isOn ? ",ON," : ",OFF")")
//bulb.toggle()
//bulb.toggle()


// Base Class and Superclass
class Vehicle {
//     state
     var speed: Int
    init(speed: Int) {
        self.speed = speed
    }
    func accelerate() {
        speed += 10
        print("Accelerating to \(speed) mph")
    }
}
// Subclass, inherits from vehicle
class ElectricCar: Vehicle {
//    State
    var batteryLevel: Int
    
    init(speed: Int, batteryLevel: Int) {
        self.batteryLevel = batteryLevel
        super.init(speed: speed)
    }
    func chargeBattery() {
        batteryLevel += 100
       print(" Battery fully charged!")
    }
    override func accelerate() {
        if batteryLevel > 0 {
            batteryLevel -= 5
            super.accelerate()
            print("Battery level: \(batteryLevel)%")
        } else {
            print("Battery empty. please charge.")
        }
    }
}

let tesla = ElectricCar(speed: 50, batteryLevel: 20)
// Inheritance
tesla.accelerate()
// Inheritance
tesla.chargeBattery()

