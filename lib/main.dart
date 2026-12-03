import 'dart:io';

String? readLine(String label) {
  stdout.write(label);
  return stdin.readLineSync()?.trim();
}

void showMenu() {
  print('Product menu');
  // TODO: Display the product codes, names, and prices from the brief.
  print('0 Finish order');
}

void main() {
  print('ABC RETAIL STORE');
  final customer = readLine('Customer name: ');
  if (customer == null) return;

  print('Customer: $customer');
  showMenu();
  // TODO: Prompt for a product code and parse the response.

  // TODO: Validate the name and membership status.
  // TODO: Use a switch to look up the product and validate the quantity.
  // TODO: Repeat ordering and handle empty orders, then calculate the discount, tax, and amount due.
  // TODO: Validate payment, print a receipt, and record the completed sale.
  // TODO: Repeat for each customer and print the closing sales report.
}
