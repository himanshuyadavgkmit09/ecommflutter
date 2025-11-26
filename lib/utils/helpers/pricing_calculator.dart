class HPricingCalculator {
  //calculate total price including tax and shipping
  static double calculateTotalPrice(double productPrice, String location) {
    double taxRate = getTaxrateForLoacation(location);
    double taxAmount = productPrice * taxRate;

    double shippingCost = getShippingCost(location);
    double totalPrice = productPrice + taxAmount + shippingCost;
    return totalPrice;
  }
  //calculate shipping cost

  static double calculateShippingCost(double productPrice, String location) {
    double shippingCost = getShippingCost(location);
    return double.parse(shippingCost.toStringAsFixed(2));
  }

  static double getTaxrateForLoacation(String location) {
    return 0.10;
  }

  static double getShippingCost(String location) {
    return 5.0;
  }
}
