import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);

        Person customer = new Customer("Yassin");
        BankAccount account = new BankAccount(1000);
        Transaction transaction = new Transaction("Start");

        int choice = 0;

        while (choice != 4) {
            System.out.println("1. Show");
            System.out.println("2. Deposit");
            System.out.println("3. Withdraw");
            System.out.println("4. Exit");

            choice = input.nextInt();

            if (choice == 1) {
                customer.show();
                System.out.println("Balance: " + account.getBalance());
                transaction.show();
            } else if (choice == 2) {
                System.out.print("Amount: ");
                double amount = input.nextDouble();
                account.deposit(amount);
                transaction = new Transaction("Deposit");
            } else if (choice == 3) {
                System.out.print("Amount: ");
                double amount = input.nextDouble();
                account.withdraw(amount);
                transaction = new Transaction("Withdraw");
            }
        }

        input.close();
    }
}
