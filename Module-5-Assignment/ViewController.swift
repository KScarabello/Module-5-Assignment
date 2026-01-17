import UIKit

final class ViewController: UIViewController {

    private let controller = AdventureController()

    private let titleLabel: UILabel = {
        let l = UILabel()
        l.text = "MyAdventure"
        l.font = .boldSystemFont(ofSize: 28)
        l.numberOfLines = 1
        l.textAlignment = .center
        return l
    }()

    private let storyLabel: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 20)
        l.numberOfLines = 0
        l.textAlignment = .left
        return l
    }()

    private let buttonsStack: UIStackView = {
        let s = UIStackView()
        s.axis = .vertical
        s.spacing = 12
        s.alignment = .fill
        s.distribution = .fillEqually
        return s
    }()

    private let restartButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.title = "Restart"
        config.baseBackgroundColor = .systemGray
        let b = UIButton(configuration: config)
        b.isHidden = true
        return b
    }()

    private var choiceButtons: [UIButton] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        restartButton.addTarget(self, action: #selector(didTapRestart), for: .touchUpInside)

        setupLayout()
        configureChoiceButtons(maxButtons: 3) // supports 2 or 3 options
        render()
    }

    private func setupLayout() {
        // A scroll view makes iPad/landscape + large text safe.
        let scroll = UIScrollView()
        let content = UIStackView()
        content.axis = .vertical
        content.spacing = 16
        content.alignment = .fill

        scroll.translatesAutoresizingMaskIntoConstraints = false
        content.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(scroll)
        scroll.addSubview(content)

        content.addArrangedSubview(titleLabel)
        content.addArrangedSubview(storyLabel)
        content.addArrangedSubview(buttonsStack)
        content.addArrangedSubview(restartButton)

        NSLayoutConstraint.activate([
            scroll.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scroll.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            scroll.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scroll.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            content.leadingAnchor.constraint(equalTo: scroll.contentLayoutGuide.leadingAnchor, constant: 20),
            content.trailingAnchor.constraint(equalTo: scroll.contentLayoutGuide.trailingAnchor, constant: -20),
            content.topAnchor.constraint(equalTo: scroll.contentLayoutGuide.topAnchor, constant: 20),
            content.bottomAnchor.constraint(equalTo: scroll.contentLayoutGuide.bottomAnchor, constant: -20),

            // Critical for iPad and rotation: content should match scroll’s width.
            content.widthAnchor.constraint(equalTo: scroll.frameLayoutGuide.widthAnchor, constant: -40)
        ])
    }

    private func configureChoiceButtons(maxButtons: Int) {
        // Create 3 buttons, hide unused depending on node choices.
        for i in 0..<maxButtons {
            var config = UIButton.Configuration.filled()
            config.title = "Choice \(i + 1)"
            config.baseBackgroundColor = .systemBlue

            let b = UIButton(configuration: config)
            b.titleLabel?.numberOfLines = 0
            b.titleLabel?.textAlignment = .center
            b.tag = i
            b.addTarget(self, action: #selector(didTapChoice(_:)), for: .touchUpInside)

            choiceButtons.append(b)
            buttonsStack.addArrangedSubview(b)

            // Comfortable tap target
            b.heightAnchor.constraint(greaterThanOrEqualToConstant: 48).isActive = true
        }
    }

    private func render() {
        let node = controller.currentNode
        storyLabel.text = node.text

        restartButton.isHidden = !node.isEnding

        // Update choices
        for (i, button) in choiceButtons.enumerated() {
            if i < node.choices.count {
                button.isHidden = false
                var config = button.configuration
                config?.title = node.choices[i].title
                button.configuration = config

                // Color endings by disabling buttons when ending
                button.isEnabled = !node.isEnding
            } else {
                button.isHidden = true
            }
        }

        // Add an ending hint
        if node.isEnding {
            titleLabel.text = node.isSuccess ? "✅ Success!" : "❌ Unsuccessful"
        } else {
            titleLabel.text = "MyAdventure"
        }
    }

    @objc private func didTapChoice(_ sender: UIButton) {
        controller.choose(index: sender.tag)
        render()
    }

    @objc private func didTapRestart() {
        controller.restart()
        render()
    }
}
