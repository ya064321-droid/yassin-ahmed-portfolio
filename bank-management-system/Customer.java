public class Customer extends Person {
    public Customer(String name) {
        super(name);
    }

    public void show() {
        System.out.println("Customer: " + getName());
    }
}
