package model;

public class Order {
    private String set1Drink, set2Drink;
    private int    set1Qty,   set2Qty;
    private double set1Total, set2Total;
    private double totalAmount, seniorDiscount, goldDiscount, amountToPay;

    public Order(String s1Drink, int s1Qty, String s2Drink, int s2Qty,
                 double s1Total, double s2Total,
                 double total, double senior, double gold, double toPay) {
        this.set1Drink      = s1Drink;
        this.set1Qty        = s1Qty;
        this.set2Drink      = s2Drink;
        this.set2Qty        = s2Qty;
        this.set1Total      = s1Total;
        this.set2Total      = s2Total;
        this.totalAmount    = total;
        this.seniorDiscount = senior;
        this.goldDiscount   = gold;
        this.amountToPay    = toPay;
    }

    public String getSet1Drink()      { return set1Drink; }
    public int    getSet1Qty()        { return set1Qty; }
    public String getSet2Drink()      { return set2Drink; }
    public int    getSet2Qty()        { return set2Qty; }
    public double getSet1Total()      { return set1Total; }
    public double getSet2Total()      { return set2Total; }
    public double getTotalAmount()    { return totalAmount; }
    public double getSeniorDiscount() { return seniorDiscount; }
    public double getGoldDiscount()   { return goldDiscount; }
    public double getAmountToPay()    { return amountToPay; }
}