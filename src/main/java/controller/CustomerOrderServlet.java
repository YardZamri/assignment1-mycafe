package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Customer;
import model.Order;

@WebServlet("/CustomerOrderServlet")
public class CustomerOrderServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session  = request.getSession();
        Customer    customer = (Customer) session.getAttribute("customer");

        String set1Drink = request.getParameter("set1Drink");
        int    set1Qty   = Integer.parseInt(request.getParameter("set1Qty"));
        String set2Drink = request.getParameter("set2Drink");
        int    set2Qty   = Integer.parseInt(request.getParameter("set2Qty"));

        // Set 1 prices: coffee=$10, milo=$13
        double p1 = set1Drink.equals("coffee") ? 10.0 : 13.0;

        // Set 2 prices: coffee=$11, milo=$15, lemon tea=$12
        double p2;
        if      (set2Drink.equals("coffee")) p2 = 11.0;
        else if (set2Drink.equals("milo"))   p2 = 15.0;
        else                                 p2 = 12.0;

        double s1Total = p1 * set1Qty;
        double s2Total = p2 * set2Qty;
        double total   = s1Total + s2Total;

        double seniorDiscount = (customer.getAge() >= 55) ? total * 0.05 : 0;
        double goldDiscount   = customer.isGoldMember()   ? total * 0.10 : 0;
        double amountToPay    = total - seniorDiscount - goldDiscount;

        Order order = new Order(
            set1Drink, set1Qty, set2Drink, set2Qty,
            s1Total, s2Total,
            total, seniorDiscount, goldDiscount, amountToPay
        );

        session.setAttribute("order", order);
        response.sendRedirect("CustomerPayment.jsp");
    }
}