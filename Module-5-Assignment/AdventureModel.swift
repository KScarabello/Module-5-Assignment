import Foundation

struct AdventureChoice {
    let title: String
    let destinationID: String
}

struct AdventureNode {
    let id: String
    let text: String
    let choices: [AdventureChoice]
    let isEnding: Bool
    let isSuccess: Bool

    init(id: String,
         text: String,
         choices: [AdventureChoice] = [],
         isEnding: Bool = false,
         isSuccess: Bool = false) {
        self.id = id
        self.text = text
        self.choices = choices
        self.isEnding = isEnding
        self.isSuccess = isSuccess
    }
}
