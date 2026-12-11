# Hands-on Skills Examination: Retail Store Sales and Transaction System

**THIS IS AN EXAM. YOUR SUBMISSION REPOSITORY MUST BE IN THE HAU-6ADET ORGANIZATION AND MUST BE PRIVATE.**

**Dart Programming | Individual examination | 120 minutes | 100 points**

The [Dart syntax reference](DART_REFERENCE.md) is permitted during the exam. Follow the exam brief for all other rules.

## Allowed tools and resources

- **Allowed.** Use Visual Studio Code to edit your own code and its integrated terminal to run Dart and Git. Use GitHub only to open the assigned starter, work in your own private activity repository, push your work, and copy your commit link. You may consult the supplied Dart syntax reference.

- **Canvas.** Use Canvas only to read the activity instructions and submit your GitHub commit URL.

- **Prohibited.** No web searches, external documentation, other repositories, chat apps, help from other people, or copied code. Disable GitHub Copilot and any other AI or code-generation extensions before you start. Do not use ChatGPT or other AI tools. Work individually.

## Build it in this order

1. Get one product working. Fill in the menu from the product table. For one valid code and quantity, look up the price and compute the gross amount.
2. Finish one sale. Apply the discount and tax, read a valid payment, and print a receipt. Run the quick check below before adding another customer.
3. Add the retries and empty-order path. Reject a bad code, an invalid quantity, and an insufficient payment without throwing away good input. Code 0 cancels an empty order.
4. Add the customer loop and report. Reset each order, update session totals only after payment, and verify the two-customer example in the brief.

## Quick checkpoint

Regular customer, one keyboard, code 0, then PHP 1,000.00 cash. The gross is PHP 850.00, discount PHP 0.00, tax PHP 102.00, payable PHP 952.00, and change PHP 48.00. When you close, the report should show one paid sale and PHP 952.00 collected.

## Definition of done

- The program runs, and its menu matches the product table.
- A valid order gives the expected receipt. Invalid inputs retry the relevant prompt, and an empty order skips payment and totals.
- Two paid customers get consecutive receipt numbers, and the closing report matches the totals in the brief.
- Your finished lib/main.dart is pushed to your private activity repo. Submit the GitHub URL containing /commit/ in Canvas.

If you run out of time, submit the best runnable commit you have. The rubric awards points for the parts that work. The single-sale criteria in the rubric are worth 75 points.

## 1. Problem scenario

A retail store needs a console-based cashier system that processes multiple customers, accepts multiple product orders, calculates discounts and simulated sales tax, validates payment, prints receipts and generates an end-of-session sales report. Develop the system using Dart and keyboard input.

## 2. Product menu

Fill in the menu with the codes, names, and prices below. Use the customer-name prompt as a reference, then write the product-code prompt and parsing yourself.

| Code | Product | Unit price (PHP) |
| --- | --- | --- |
| 101 | Keyboard | 850.00 |
| 102 | Mouse | 450.00 |
| 103 | USB Flash Drive | 650.00 |
| 104 | Headset | 1,200.00 |
| 105 | Webcam | 1,500.00 |
| 0 | Finish order | — |

## 3. Functional requirements

1. Accept a nonempty customer name and membership status (Y/N, case insensitive).
2. Display the product menu and repeatedly accept product codes and positive integer quantities. Use switch-case to identify products. Calculate item subtotals and accumulate total quantity and gross amount. Code 0 ends ordering; repeated product codes are allowed.
3. Reject invalid codes, nonnumeric quantities and zero or negative quantities. Re-prompt the relevant field without losing valid orders. Selecting 0 before any purchase cancels the order, skips checkout and proceeds to the prompt for another customer.
4. Determine one discount rate using the table below and if-else if-else statements.
5. Calculate discounted subtotal, simulated 12% sales tax and total payable. Repeatedly request a valid, finite cash payment at least equal to the total payable. Each retry replaces the previous payment; do not accumulate failed payments.
6. Print the receipt in the required format below after successful payment. Increment transaction number only for a completed sale.
7. Ask whether to process another customer (Y/N, case insensitive); validate the response. Reset customer-specific totals for each new customer but preserve session totals.
8. When the cashier chooses N, print the sales report described below.

## 4. Discount rules

| Gross purchase subtotal (PHP) | Regular | Member |
| --- | --- | --- |
| Below 2,000 | 0% | 3% |
| 2,000 to below 5,000 | 5% | 8% |
| 5,000 to below 10,000 | 10% | 13% |
| 10,000 and above | 15% | 18% |

## 5. Computation rules

Prices are tax-exclusive for this simulation. Apply the discount before the 12% tax. Round the discount and tax to centavos before computing totals. Display monetary amounts to two decimal places.

| Value | Formula |
| --- | --- |
| Item subtotal | Unit price × quantity |
| Gross amount | Sum of item subtotals |
| Discount amount | Gross amount × discount rate |
| Net subtotal | Gross amount − discount amount |
| Sales tax | Net subtotal × 0.12 |
| Total payable | Net subtotal + sales tax |
| Change | Cash payment − total payable |

## 6. Receipt fields and example

Include all receipt fields with clear labels and display money to two decimal places. Any readable layout earns the same credit. Dividers, alignment, commas, and zero padding are optional. Compute values from the order and number completed sales in order.

```text
============================================
           ABC RETAIL STORE
            CUSTOMER RECEIPT
============================================
Transaction No. : 0001
Customer        : Juan Dela Cruz
Membership      : Member
--------------------------------------------
Total Items     : 7
Gross Amount    : PHP 6,200.00
Discount (13%)  : PHP   806.00
Net Subtotal    : PHP 5,394.00
Sales Tax (12%) : PHP   647.28
--------------------------------------------
TOTAL PAYABLE   : PHP 6,041.28
Cash Payment    : PHP 6,500.00
CHANGE          : PHP   458.72
============================================
          Thank you for shopping!
============================================
```

**Sample inputs:** Member; product 101 × 2, product 104 × 3, product 102 × 2, code 0; payment PHP 6,500.00. A payment of PHP 5,000.00 must be rejected.

## 7. Multiple transactions and end-of-session report

After each completed or cancelled order, prompt: `Process another customer? (Y/N):` When N is selected, show the following report. Count only paid transactions. Total sales collected is the sum of amounts payable, not cash tendered. Average transaction value is total sales divided by completed transactions; highest transaction is the maximum payable. If no transaction is completed, show zero for all values.

Example: after the first customer above, a regular customer purchases two keyboards and one webcam (gross PHP 3,200.00), pays the exact amount, and selects N.

```text
============================================
          END-OF-SESSION SALES REPORT
============================================
Total Transactions : 2
Total Items Sold   : 10
Gross Sales        : PHP 9,400.00
Total Discounts    : PHP   966.00
Total Sales Tax    : PHP 1,012.08
Total Sales        : PHP 9,446.08
Average Sale       : PHP 4,723.04
Highest Sale       : PHP 6,041.28
============================================
```

## 8. Required programming constructs

Use dart:io, stdin.readLineSync(), appropriate numeric parsing, int, double, String and bool, arithmetic and logical operators, compound assignment, if-else if-else, switch-case, while for validation, do-while for multiple customers, nested loops, string interpolation and toStringAsFixed(2). No Flutter, database, classes or external packages are required. The program must run using the Dart SDK.

## 9. Grading rubric (100 points)

Start with one working sale for up to 75 points. Accept a customer and their membership status, take an order, compute the amount due, validate payment, and print a receipt. A program that completes the single-sale criteria can earn 75/100 without the multi-customer loop or closing report. Each criterion earns partial credit for the behavior that works.

| Stage | Criterion | Points |
| --- | --- | ---: |
| Single sale | Customer name and membership input | 10 |
| Single sale | Product menu and selection using switch-case | 10 |
| Single sale | Item quantities, order loop, and gross subtotal | 10 |
| Single sale | Discount rate and discount amount for members and regular customers | 15 |
| Single sale | Tax, payable amount, and change with correct rounding | 15 |
| Single sale | Valid cash payment and retry for invalid or insufficient payment | 10 |
| Single sale | Readable receipt with the required fields | 5 |
| Extension | Product and quantity retries, empty-order handling, and another customer with fresh totals and sequential receipts | 10 |
| Extension | Closing sales report | 10 |
| Extension | Clear names and consistent indentation | 5 |
| | **Total** | **100** |

For a quick check, order one keyboard as a regular customer. Enter PHP 900 first and confirm the program asks for payment again. Then enter PHP 1,000. Expect PHP 952.00 payable and PHP 48.00 change. The public test checks student.json only. Use this checkout to check your program.

## 10. Submission and examination rules

Submit the full GitHub URL of the commit that contains your finished Dart source in lib/main.dart. Open the commit page in your private activity repository and copy the URL containing /commit/.

This is an individual examination. AI-assisted coding tools, copying code, and unauthorized assistance are prohibited. Suspected unauthorized assistance will be flagged for verification, not treated as conclusive proof by itself. The instructor may require a live explanation, code tracing or modification. Confirmed violations are handled under university academic integrity policies. Follow the instructor's late submission policy.
