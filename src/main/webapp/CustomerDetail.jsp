<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
    <!DOCTYPE html>
    <html>

    <!-- Nurul Hidayat binti Zamri SX181930CSJF04 -->

    <meta charset="ISO-8859-1">

    <head>
        <title>Customer Info</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.3.1/css/bootstrap.min.css">
        <style>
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
        <div class="container-fluid">
            <h3>MyCafe</h3>

            <form method="post" action="CustomerDetailServlet" onsubmit="return validateDetail()">
                <div class="col-lg-4">
                    <h4>Customer Detail</h4>

                    <div class="form-group">
                        <label for="fullname">Fullname : </label>
                        <input class="form-control" type="text" id="fullname" name="fullname" placeholder="mandatory. 10 - 30 characters long"><br>
                    </div>

                    <div class="form-group">
                        <label for="age">Your Age This Year : </label>
                        <input class="form-control" type="number" id="age" name="age" placeholder="mandatory. range 1 - 100"><br>
                    </div>

                    <div class="form-group">
                        <label for="address">Shipping Address : </label><br>
                        <textarea id="address" name="address" placeholder="mandatory. 20 - 100 characters" rows="4" cols="53"></textarea><br><br>
                    </div>

                    <div class="form-group">
                        <label for="membership">Have Gold Membership ? &nbsp;&nbsp;</label>
                        <input name="goldMembership" type="radio" value="yes" checked /> Yes
                        <input name="goldMembership" type="radio" value="no" /> No
                        <br><br><br>
                    </div>

                    <input class="btn" type="submit" value="Proceed">
                    <input class="btn" type="reset" value="Reset">

                </div>
            </form>
        </div>

        <script>
            function validateDetail() {
                var name = document.getElementById("fullname").value.trim();
                var age = document.getElementById("age").value;
                var addr = document.getElementById("address").value.trim();

                if (name.length < 10 || name.length > 30) {
                    alert("Full Name must be between 10 and 30 characters.");
                    return false;
                }
                if (age === "" || isNaN(age) || parseInt(age) < 1 || parseInt(age) > 100) {
                    alert("Age must be a positive integer between 1 and 100.");
                    return false;
                }
                if (addr.length < 20 || addr.length > 100) {
                    alert("Shipping Address must be between 20 and 100 characters.");
                    return false;
                }
                return true;
            }
        </script>

    </body>

    </html>