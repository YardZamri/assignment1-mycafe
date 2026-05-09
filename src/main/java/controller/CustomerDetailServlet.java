package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Customer;

@WebServlet("/CustomerDetailServlet")
public class CustomerDetailServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String  fullName = request.getParameter("fullname");
        int     age      = Integer.parseInt(request.getParameter("age"));
        String  address  = request.getParameter("address");
        boolean gold     = "yes".equals(request.getParameter("goldMembership"));

        Customer customer = new Customer(fullName, age, address, gold);

        HttpSession session = request.getSession();
        session.setAttribute("customer", customer);

        response.sendRedirect("CustomerOrder.jsp");
    }
}