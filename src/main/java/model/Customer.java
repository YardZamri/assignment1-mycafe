package model;

public class Customer {
    private String fullName;
    private String shippingAddress;
    private int age;
    private boolean goldMember;

    public Customer(String fullName, int age, String shippingAddress, boolean goldMember) {
        this.fullName = fullName;
        this.age = age;
        this.shippingAddress = shippingAddress;
        this.goldMember = goldMember;
    }

    public String getFullName()        { return fullName; }
    public int getAge()                { return age; }
    public String getShippingAddress() { return shippingAddress; }
    public boolean isGoldMember()      { return goldMember; }
}