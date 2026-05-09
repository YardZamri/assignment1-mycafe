<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
    <!DOCTYPE html>
    <html>
    <!-- Nurul Hidayat binti Zamri SX181930CSJF04 -->

    <head>
        <title>Customer Order</title>
        <meta charset="ISO-8859-1">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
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
                width: 30%;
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
        <div class="container">
            <form action="CustomerOrderServlet" method="post" onsubmit="return validateOrder()">
                <h3>MyCafe</h3>
                <h5>Complete Your Order</h5>

                <table class="table table-dark tbl">
                    <tr>
                        <td><img src="images/hashbrown.jpg" width="356" height="263" alt="hashbrown" /></td>
                        <td><img src="images/hotcakes.jpg" width="356" height="263" alt="hotcakes" /></td>
                    </tr>

                    <tr>
                        <td><input name="hashbrownChkbox" type="checkbox" value="hashbrown" checked> Set 1: Hashbrown with drink
                        </td>
                        <td><input name="hotcakesChkbox" type="checkbox" value="hotcakes" checked> Set 2: Hot Pancakes with drink
                        </td>
                    </tr>

                    <tr>
                        <td>Select Drink:
                            <select required name="set1Drink" id="set1Drink">
                <option value="" disabled selected>Select drink...</option>
                <option value="coffee">coffee</option>
                <option value="milo">milo</option>
              </select>
                        </td>
                        <td>Select Drink:
                            <select required name="set2Drink" id="set2Drink">
                <option value="" disabled selected>Select drink...</option>
                <option value="coffee">coffee</option>
                <option value="milo">milo</option>
                <option value="lemon tea">lemon tea</option>
              </select>
                        </td>
                    </tr>

                    <tr>
                        <td>Quantity: <input type="number" id="qty1" name="set1Qty" value="0" min="0" max="20" size="5" /></td>
                        <td>Quantity: <input type="number" id="qty2" name="set2Qty" value="0" min="0" max="20" size="5" /></td>
                    </tr>

                    <tr>
                        <td>
                            <div style="text-align: left;">Price/Set (Set 1 with) :<br> Coffee : $10.00<br> Milo : $13.00<br>
                            </div>
                        </td>
                        <td>
                            <div style="text-align: left;">Price/Set (Set 2 with) :<br> Coffee : $11.00<br> Milo : $15.00<br> Lemon Tea : $12.00<br>
                            </div>
                        </td>
                    </tr>
                </table>

                <input class="btn" type="submit" value="Order" name="orderBtn" />
                <input class="btn" type="reset" value="Reset" name="resetBtn" />
                <br>
            </form>
        </div>

        <script>
            function validateOrder() {
                var q1 = parseInt(document.getElementById("qty1").value);
                var q2 = parseInt(document.getElementById("qty2").value);

                if (isNaN(q1) || q1 < 0 || q1 > 20) {
                    alert("Set 1 Quantity must be between 0 and 20.");
                    return false;
                }
                if (isNaN(q2) || q2 < 0 || q2 > 20) {
                    alert("Set 2 Quantity must be between 0 and 20.");
                    return false;
                }
                return true;
            }
        </script>

    </body>

    </html>