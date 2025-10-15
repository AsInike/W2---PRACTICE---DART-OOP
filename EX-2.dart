class BankAccount {
    String name;
    int id;
    double balance; 
    BankAccount(this.id, this.name) : balance = 0.0;

    double getBalance(){
        return balance;
    }
    double withdraw(double amount) {
        if (amount > balance) {
            throw Exception("Insufficient balance for withdrawal!");
        }
        balance -= amount;
        return balance;
    }
    double credit(double amount) {
        balance += amount;
        return balance;
    }
}

class Bank {
    String name;
    Map<int, BankAccount> accounts = {};

    Bank({required this.name});

    BankAccount createAccount(int id, String name) {
        if (accounts.containsKey(id)) {
            throw Exception("Account with ID $id already exists!");
        }
        BankAccount newAccount = BankAccount(id, name);
        accounts[id] = newAccount;
        return newAccount;
    }
}
 
void main() {

  Bank myBank = Bank(name: "CADT Bank");
  BankAccount ronanAccount = myBank.createAccount(100, 'Ronan');

  print(ronanAccount.balance); // Balance: $0
  ronanAccount.credit(100);
  print(ronanAccount.balance); // Balance: $100
  ronanAccount.withdraw(50);
  print(ronanAccount.balance); // Balance: $50

  try {
    ronanAccount.withdraw(75); // This will throw an exception
  } catch (e) {
    print(e); // Output: Insufficient balance for withdrawal!
  }

  try {
    myBank.createAccount(100, 'Honlgy'); // This will throw an exception
  } catch (e) {
    print(e); // Output: Account with ID 100 already exists!
  }
}
