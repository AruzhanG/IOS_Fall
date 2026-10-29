import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var totalPriceLabel: UILabel!
    @IBOutlet weak var quantityLabel: UILabel!
    @IBOutlet weak var quantityStepper: UIStepper!

    @IBOutlet weak var smallButton: UIButton!
    @IBOutlet weak var mediumButton: UIButton!
    @IBOutlet weak var largeButton: UIButton!

    var selectedPrice = 1450
    var selectedSize = "Medium"
    var quantity = 1

    override func viewDidLoad() {
        super.viewDidLoad()
        quantityStepper.value = 1
        updateOrder()
    }

    @IBAction func smallTapped(_ sender: UIButton) {
        selectedPrice = 1150
        selectedSize = "Small"
        updateOrder()
    }

    @IBAction func mediumTapped(_ sender: UIButton) {
        selectedPrice = 1450
        selectedSize = "Medium"
        updateOrder()
    }

    @IBAction func largeTapped(_ sender: UIButton) {
        selectedPrice = 1750
        selectedSize = "Large"
        updateOrder()
    }

    @IBAction func quantityChanged(_ sender: UIStepper) {
        quantity = Int(sender.value)
        updateOrder()
    }

    func updateOrder() {
        totalPriceLabel.text = "\(selectedPrice * quantity) ₸"
        quantityLabel.text = "Quantity: \(quantity)"

        smallButton.alpha = selectedSize == "Small" ? 1.0 : 0.5
        mediumButton.alpha = selectedSize == "Medium" ? 1.0 : 0.5
        largeButton.alpha = selectedSize == "Large" ? 1.0 : 0.5
    }

    @IBAction func orderTapped(_ sender: UIButton) {
        let alert = UIAlertController(
            title: "Order confirmed!",
            message: "\(quantity) × \(selectedSize) Latte\nTotal: \(selectedPrice * quantity) ₸",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(
            title: "OK",
            style: .default
        ))

        present(alert, animated: true)
    }
}
