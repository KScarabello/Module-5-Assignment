import Foundation

final class AdventureController {

    private let nodes: [String: AdventureNode]
    private(set) var currentNode: AdventureNode

    init() {

        let start = AdventureNode(
            id: "start",
            text: "You wake up lying in the middle of a meadow, surrounded by dense forest. The sky is bright, the grass is cool, and you have absolutely no idea how you got here.",
            choices: [
                AdventureChoice(title: "Head toward the trees to find a way out", destinationID: "forestWalk"),
                AdventureChoice(title: "Break into song to summon an alien spaceship", destinationID: "singAliens")
            ]
        )


        let forestWalk = AdventureNode(
            id: "forestWalk",
            text: "You walk for hours. Your stomach growls. Your legs ache. The light starts to fade, and the forest gets louder in that unsettling, nighttime way.",
            choices: [
                AdventureChoice(title: "Forage for food", destinationID: "forage"),
                AdventureChoice(title: "Find shelter", destinationID: "shelter")
            ]
        )


        let singAliens = AdventureNode(
            id: "singAliens",
            text: "You sing with confidence. Ten minutes later, a spaceship actually arrives. You’re thrilled—until you learn they don’t have a single extra Cheeto on board.",
            choices: [
                AdventureChoice(title: "Stay on Earth to acquire more Cheetos", destinationID: "stayForCheetos"),
                AdventureChoice(title: "Give up Cheetos forever and join alien society", destinationID: "joinAliens")
            ]
        )


        let forage = AdventureNode(
            id: "forage",
            text: "You forage like your ancestors would want. You find berries that look *probably* edible and mushrooms that look *definitely* suspicious.\n\nYou eat carefully, survive the night, and eventually stumble onto a trail leading out of the forest.",
            isEnding: true,
            isSuccess: true
        )

        let shelter = AdventureNode(
            id: "shelter",
            text: "You build a shelter that is… technically shelter-shaped. It keeps you dry, mostly. You drift off listening to the forest.\n\nIn the morning, you wake up oddly calm—still lost, but accepting. You live your life until you die peacefully.",
            isEnding: true,
            isSuccess: false
        )

        let stayForCheetos = AdventureNode(
            id: "stayForCheetos",
            text: "You choose Earth. Not because it’s safe. Not because it makes sense. But because you refuse to live in a universe without Cheetos.\n\nYou live your life until you die peacefully, with your priorities intact.",
            isEnding: true,
            isSuccess: false
        )

        let joinAliens = AdventureNode(
            id: "joinAliens",
            text: "You board the ship and leave Cheetos behind forever. Alien society is strangely kind. The technology is incredible. The communication is… mostly telepathic vibes.\n\nOver time, you achieve permanent peace, happiness, and bliss. Good job!",
            isEnding: true,
            isSuccess: true
        )

        let allNodes = [start, forestWalk, singAliens, forage, shelter, stayForCheetos, joinAliens]
        var dict: [String: AdventureNode] = [:]
        allNodes.forEach { dict[$0.id] = $0 }

        self.nodes = dict
        self.currentNode = start
    }

    func choose(index: Int) {
        guard index >= 0, index < currentNode.choices.count else { return }
        let nextID = currentNode.choices[index].destinationID
        if let next = nodes[nextID] {
            currentNode = next
        }
    }

    func restart() {
        if let start = nodes["start"] {
            currentNode = start
        }
    }
}
