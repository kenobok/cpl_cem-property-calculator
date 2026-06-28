import 'dart:math';

// Function to calculate mortgage payments (Naira based)
double mortgagePayment(double loan, double annualRate, int years) {
  if (annualRate == 0) {
    return loan / (years * 12);
  }
  final r = annualRate / 100 / 12;
  final n = years * 12;

  return loan * (r * pow(1 + r, n)) / (pow(1 + r, n) - 1);
}

// Function to calculate ROI (Naira based)
double roi(double purchasePrice, double annualRent, double expenses) {
  return ((annualRent - expenses) / purchasePrice) * 100;
}

// Function to estimate construction cost in Naira
double constructionCost(double area, double costPerUnit) {
  if (area <= 0 || costPerUnit <= 0) {
    return 0;
  }
  return area * costPerUnit;
}

// Function to estimate the number of bricks (Naira based)
double bricksNeeded(double wallArea, double bricksPerSqUnit) {
  if (wallArea <= 0 || bricksPerSqUnit <= 0) {
    return 0;
  }
  return (wallArea * bricksPerSqUnit).ceilToDouble();
}