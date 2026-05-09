<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
    <%@ page import="model.Customer, model.Order" %>
        <% Customer c=(Customer) session.getAttribute("customer"); Order o=(Order) session.getAttribute("order"); %>
            <!DOCTYPE html>
            <html>
            <!-- Nurul Hidayat binti Zamri SX181930CSJf04 -->

            <head>
                <meta charset="ISO-8859-1">
                <title>Cust Payment</title>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
                <style>
                    .tbl {
                        width: 100%;
                        color: #f8f9fa;
                        font-weight: 600;
                        background-color: #505050;
                        border: 1px solid #008080;
                        margin-top: 1.5em;
                        margin-bottom: 1em;
                    }
                    
                    .btn {
                        transition: all .5s ease;
                        width: 50%;
                        border-radius: 30px;
                        color: #008080;
                        font-weight: 600;
                        background-color: #fff;
                        border: 1px solid #008080;
                        margin-top: 1.5em;
                        margin-bottom: 1em;
                    }
                    
                    .btn:hover,
                    .btn:focus {
                        background-color: #008080;
                        color: #fff;
                    }
                </style>
            </head>

            <body>
                <div class="container-fluid">
                    <h3>MyCafe</h3>
                    <h5>Payment</h5>

                    <form method="post" action="CustomerPaymentServlet">
                        <div class="col-lg-5">

                            <!-- Customer Name -->
                            <p>Customer Name:<br>
                                <span style="color:red"><b>
                                        <%= c.getFullName() %>
                                    </b></span>
                            </p>

                            <!-- Order Table -->
                            <table class="table table-dark tbl">
                                <tr>
                                    <th>Meal Set</th>
                                    <th>Drink</th>
                                    <th>Quantity</th>
                                    <th>Price</th>
                                </tr>
                                <% if (o.getSet1Qty()> 0) { %>
                                    <tr>
                                        <td>Hashbrowns</td>
                                        <td>
                                            <%= o.getSet1Drink() %>
                                        </td>
                                        <td>
                                            <%= o.getSet1Qty() %>
                                        </td>
                                        <td>$
                                            <%= String.format("%.2f", o.getSet1Total()) %>
                                        </td>
                                    </tr>
                                    <% } %>
                                        <% if (o.getSet2Qty()> 0) { %>
                                            <tr>
                                                <td>Hot Cakes</td>
                                                <td>
                                                    <%= o.getSet2Drink() %>
                                                </td>
                                                <td>
                                                    <%= o.getSet2Qty() %>
                                                </td>
                                                <td>$
                                                    <%= String.format("%.2f", o.getSet2Total()) %>
                                                </td>
                                            </tr>
                                            <% } %>
                            </table>

                            <!-- Payment Summary -->
                            <p>Total Amount:<br>
                                <b>$<%= String.format("%.2f", o.getTotalAmount()) %></b>
                            </p>

                            <p>5% Senior Citizen (Age 55 years old and above) Discount:<br>
                                <b>$<%= String.format("%.2f", o.getSeniorDiscount()) %></b>
                            </p>

                            <p>10% Gold Membership Discount:<br>
                                <b>$<%= String.format("%.2f", o.getGoldDiscount()) %></b>
                            </p>

                            <p>Total Discount:<br>
                                <b>$<%= String.format("%.2f", o.getSeniorDiscount() + o.getGoldDiscount()) %></b>
                            </p>

                            <p>Amount to Pay:<br>
                                <b>$<%= String.format("%.2f", o.getAmountToPay()) %></b>
                            </p>

                            <!-- Payment Method -->
                            <div class="form-group">
                                <label for="payment">Payment Method : </label>
                                <select required name="paymentMethod">
                                    <option value="" disabled selected>Select your payment method...</option>
                                    <option value="Online Banking">Online Banking</option>
                                    <option value="Credit/Debit Card">Credit/Debit Card</option>
                                    <option value="E-Wallet">E-Wallet</option>
                                </select>
                                <br><br>
                            </div>

                            <input class="btn" type="submit" value="confirm payment" name="orderBtn" />

                        </div>
                    </form>
                </div>
            </body>

            </html>