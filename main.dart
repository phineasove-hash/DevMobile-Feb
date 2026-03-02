class Expense {
  String description;
  double amount;

  Expense(this.description, this.amount);
}

List<Expense> expenses = []; //- List<Expense> → déclare une liste qui ne peut contenir que des objets de type Expense.


void main() {
  Expense expense1 = Expense("FOOD", 25.5);
  Expense expense2 = Expense("transport", 10.0);

  expenses.add(expense1); // Ajoute expense1 dans la liste de expenses.
  expenses.add(expense2); // Ajoute expense2 dans la liste de expenses.

  for (var expense in expenses) {
    print("${expense.description} - ${expense.amount}"); //Affiche le montant et la description de chaque depense dans la liste expenses.
  }
}


