
import UIKit

class ViewController: UIViewController {


    @IBOutlet weak var headerLabel: UILabel!
    @IBOutlet weak var cardView: UIView!
    @IBOutlet weak var movieImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var randomButton: UIButton!


    private var currentMovieIndex: Int?

    private let subtitleLabel = UILabel()
    private let categoryLabel = UILabel()
    private let counterLabel = UILabel()
    private let dividerView = UIView()

    private let backgroundColor = UIColor(
        red: 0.975,
        green: 0.975,
        blue: 0.965,
        alpha: 1
    )

    private let primaryColor = UIColor(
        red: 0.10,
        green: 0.10,
        blue: 0.10,
        alpha: 1
    )

    private let secondaryColor = UIColor(
        red: 0.48,
        green: 0.48,
        blue: 0.48,
        alpha: 1
    )


    override func viewDidLoad() {
        super.viewDidLoad()

        setupStyle()
        showRandomMovie(animated: false)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        layoutScreen()
    }


    @IBAction func randomButtonTapped(_ sender: UIButton) {
        showRandomMovie(animated: true)
    }


    private func setupStyle() {


        view.backgroundColor = backgroundColor


        headerLabel.text = "Movie Roulette"
        headerLabel.font = .systemFont(
            ofSize: 34,
            weight: .bold
        )
        headerLabel.textColor = primaryColor
        headerLabel.textAlignment = .left
        headerLabel.adjustsFontSizeToFitWidth = true
        headerLabel.minimumScaleFactor = 0.75


        subtitleLabel.text = "A little surprise for movie night."
        subtitleLabel.font = .systemFont(
            ofSize: 15,
            weight: .regular
        )
        subtitleLabel.textColor = secondaryColor
        subtitleLabel.textAlignment = .left

        view.addSubview(subtitleLabel)


        categoryLabel.text = "TODAY'S PICK"
        categoryLabel.font = .systemFont(
            ofSize: 11,
            weight: .semibold
        )
        categoryLabel.textColor = secondaryColor
        categoryLabel.textAlignment = .left

        view.addSubview(categoryLabel)


        counterLabel.text = "01 / 10"
        counterLabel.font = .monospacedDigitSystemFont(
            ofSize: 12,
            weight: .medium
        )
        counterLabel.textColor = secondaryColor
        counterLabel.textAlignment = .right

        view.addSubview(counterLabel)


        cardView.backgroundColor = .white
        cardView.layer.cornerRadius = 24
        cardView.layer.masksToBounds = false

        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOpacity = 0.055
        cardView.layer.shadowRadius = 18
        cardView.layer.shadowOffset = CGSize(
            width: 0,
            height: 6
        )


        movieImageView.contentMode = .scaleAspectFit
        movieImageView.clipsToBounds = true
        movieImageView.layer.cornerRadius = 16
        movieImageView.backgroundColor = UIColor(
            red: 0.95,
            green: 0.95,
            blue: 0.95,
            alpha: 1
        )


        titleLabel.font = .systemFont(
            ofSize: 25,
            weight: .bold
        )
        titleLabel.textColor = primaryColor
        titleLabel.textAlignment = .left
        titleLabel.numberOfLines = 0


        descriptionLabel.font = .systemFont(
            ofSize: 15,
            weight: .regular
        )
        descriptionLabel.textColor = secondaryColor
        descriptionLabel.textAlignment = .left
        descriptionLabel.numberOfLines = 0


        dividerView.backgroundColor = UIColor(
            red: 0.91,
            green: 0.91,
            blue: 0.91,
            alpha: 1
        )

        cardView.addSubview(dividerView)


        var config = UIButton.Configuration.filled()

        config.title = "Surprise me"
        config.image = UIImage(
            systemName: "shuffle"
        )
        config.imagePlacement = .leading
        config.imagePadding = 10

        config.baseBackgroundColor = primaryColor
        config.baseForegroundColor = .white

        config.cornerStyle = .capsule

        config.titleTextAttributesTransformer =
            UIConfigurationTextAttributesTransformer {
                attributes in

                var newAttributes = attributes
                newAttributes.font = .systemFont(
                    ofSize: 17,
                    weight: .semibold
                )
                return newAttributes
            }

        randomButton.configuration = config

        randomButton.layer.cornerRadius = 28
        randomButton.layer.shadowColor = UIColor.black.cgColor
        randomButton.layer.shadowOpacity = 0.12
        randomButton.layer.shadowRadius = 10
        randomButton.layer.shadowOffset = CGSize(
            width: 0,
            height: 5
        )
    }


    private func layoutScreen() {

        let safe = view.safeAreaInsets
        let width = view.bounds.width
        let height = view.bounds.height

        let margin: CGFloat = 24
        let contentWidth = max(0, width - margin * 2)


        headerLabel.frame = CGRect(
            x: margin,
            y: safe.top + 20,
            width: contentWidth,
            height: 44
        )
        // Subtitle

        subtitleLabel.frame = CGRect(
            x: margin,
            y: headerLabel.frame.maxY + 5,
            width: contentWidth,
            height: 24
        )


        let sectionY = subtitleLabel.frame.maxY + 28

        categoryLabel.frame = CGRect(
            x: margin + 2,
            y: sectionY,
            width: contentWidth * 0.65,
            height: 18
        )

        counterLabel.frame = CGRect(
            x: margin + contentWidth * 0.65,
            y: sectionY,
            width: contentWidth * 0.35,
            height: 18
        )


        let buttonHeight: CGFloat = 58

        randomButton.frame = CGRect(
            x: margin,
            y: height - safe.bottom - 24 - buttonHeight,
            width: contentWidth,
            height: buttonHeight
        )


        let cardTop = categoryLabel.frame.maxY + 14
        let cardBottom = randomButton.frame.minY - 24

        let cardHeight = max(
            0,
            cardBottom - cardTop
        )

        cardView.frame = CGRect(
            x: margin,
            y: cardTop,
            width: contentWidth,
            height: cardHeight
        )

        cardView.layer.shadowPath = UIBezierPath(
            roundedRect: cardView.bounds,
            cornerRadius: 24
        ).cgPath


        let padding: CGFloat = 18
        let innerWidth = max(
            0,
            cardView.bounds.width - padding * 2
        )

        let fittingSize = CGSize(
            width: innerWidth,
            height: .greatestFiniteMagnitude
        )

        let titleHeight = ceil(
            titleLabel.sizeThatFits(fittingSize).height
        )

        let descriptionHeight = ceil(
            descriptionLabel.sizeThatFits(fittingSize).height
        )

        let spacing: CGFloat = 12
        let bottomPadding: CGFloat = 20

        // Poster gets remaining available space

        let posterHeight = max(
            0,
            cardHeight
            - padding
            - titleHeight
            - descriptionHeight
            - spacing * 2
            - bottomPadding
            - 1
        )

        movieImageView.frame = CGRect(
            x: padding,
            y: padding,
            width: innerWidth,
            height: posterHeight
        )


        titleLabel.frame = CGRect(
            x: padding,
            y: movieImageView.frame.maxY + spacing,
            width: innerWidth,
            height: titleHeight
        )


        descriptionLabel.frame = CGRect(
            x: padding,
            y: titleLabel.frame.maxY + 8,
            width: innerWidth,
            height: descriptionHeight
        )


        dividerView.frame = CGRect(
            x: padding,
            y: cardView.bounds.height - 12,
            width: innerWidth,
            height: 1
        )
    }


    private func showRandomMovie(animated: Bool) {

        guard !movies.isEmpty else {
            return
        }


        let availableIndices = movies.indices.filter {
            $0 != currentMovieIndex
        }

        guard let newIndex =
            availableIndices.randomElement()
            ?? movies.indices.randomElement()
        else {
            return
        }

        currentMovieIndex = newIndex

        let movie = movies[newIndex]

        let update = {

            self.movieImageView.image = UIImage(
                named: movie.imageName
            )

            self.titleLabel.text = movie.title

            self.descriptionLabel.text = movie.description

            self.counterLabel.text = String(
                format: "%02d / %02d",
                newIndex + 1,
                movies.count
            )

            self.layoutScreen()
        }


        if animated {

            UIView.transition(
                with: cardView,
                duration: 0.35,
                options: [
                    .transitionCrossDissolve,
                    .allowUserInteraction
                ],
                animations: update
            )

            UIView.animate(
                withDuration: 0.15,
                animations: {
                    self.randomButton.transform =
                        CGAffineTransform(
                            scaleX: 0.97,
                            y: 0.97
                        )
                },
                completion: { _ in

                    UIView.animate(
                        withDuration: 0.2
                    ) {
                        self.randomButton.transform = .identity
                    }
                }
            )

        } else {
            update()
        }
    }
}
