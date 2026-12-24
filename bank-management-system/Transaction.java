public class Transaction {
    private String type;

    public Transaction(String type) {
        this.type = type;
    }

    public void show() {
        System.out.println("Transaction: " + type);
    }
}
