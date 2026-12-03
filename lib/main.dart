import 'dart:io';

String? readLine(String label) {
  stdout.write(label);
  return stdin.readLineSync()?.trim();
}

void showMenu() {
  print('''
Product menu
101  Keyboard          PHP 850.00
102  Mouse             PHP 450.00
103  USB Flash Drive    PHP 650.00
104  Headset          PHP 1,200.00
105  Webcam           PHP 1,500.00
  0  Finish order
''');
}

void main() {
  print('ABC RETAIL STORE');
  final customer = readLine('Customer name: ');
  if (customer == null) return;

  print('Customer: $customer');
  showMenu();
  final productCode = readLine('Product code: ');
  if (productCode == null) return;
  if (productCode == '0') {
    print('Order cancelled.');
    return;
  }

  // TODO: Validate the name and membership status.
  // TODO: Use a switch to look up the product and validate the quantity.
  // TODO: Repeat ordering, then calculate the discount, tax, and amount due.
  // TODO: Validate payment, print a receipt, and record the completed sale.
  // TODO: Repeat for each customer and print the closing sales report.
  print('Entered product code: $productCode');
}
