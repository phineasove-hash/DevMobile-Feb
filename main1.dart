import 'dart:io'; // Obligatoire pour utiliser stdin et stdout pour lire et ecire dans la console.

class Expense {
  String description;
  double amount;

  Expense(this.description, this.amount);
}

List<Expense> expenses = []; //- List<Expense> → déclare une liste qui ne peut contenir que des objets de type Expense.
void main() {
  while (true) {
    // Boucle principale.

    // Afficher le menu.
    print("\nExpense Tracker Menu:");
    print("1. Add Expense");
    print("2. View Expenses");
    print("3. Calculate Total");
    print("4. Exit");

    //Lire le choix.
    stdout.write("Choose an option: ");
    String? choice = stdin.readLineSync(); // Lire la saisie de l’utilisateur avant le switch.

    switch (choice) {
      case '1':
        addExpense();
        break;

      case '2':
        viewExpenses();
        break;

      case '3':
        calculateTotal();
        break;

      case '4':
        print("Exiting...");
        return; // Quitte le programme.

      default:
        print("Invalid choice !");
    }
  }
}

void addExpense() {
  // Lire la description
  stdout.write("Enter description: ");
  String? desc = stdin.readLineSync(); // ? signifie que la var peut = 0. Et stdin.readLineSync() permet de lire ce que l'utilisateur a saisi.

  //Lire le montant et convertir en double.
  stdout.write("Enter amount: ");
  String? amountStr = stdin.readLineSync(); // Lire le montant saisi par l'utilisateur et le stocker dans une variable de type String.
  double? amount = double.tryParse(amountStr ?? "0") ?? 0; // Convertir la chaine de caractere en double et retourne 0 si elle echoue.

  // Creer la depense
  Expense expense = Expense(desc ?? "", amount); // 
  expenses.add(expense); //

  print("Expense added successfully !");
}

void viewExpenses() {
  if (expenses.isEmpty) {
    print("No expenses to display.");
  } else {
    print("\nExpenses:");
    for (int i = 0; i < expenses.length; i++) {
      //
      Expense expense = expenses[i]; //
      print(
        "${i + 1}. ${expense.description}: \$${expense.amount.toStringAsFixed(2)}",
      ); //
    }
  }
}

void calculateTotal() {
  double total = 0;
  for (Expense expense in expenses) {
    total += expense.amount;
  }
  print("\nTotal Expenses: \$${total.toStringAsFixed(2)}");
}
