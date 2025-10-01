func isProperly(sequence: String) -> Bool {
    var history = [String]()
    
    for char in sequence {
        if char == "(" {
            history.append("(")
            continue
        }
        
        if history.last == "(" {
            history.removeLast()
        } else {
            return false
        }
    }
    
    return history.isEmpty
    
}
