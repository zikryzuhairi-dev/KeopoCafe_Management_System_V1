<%-- 
    Document   : login
    Created on : 10 Jun 2026, 11:54:04 pm
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login Page</title>
        <style>
            body{
            margin:0;
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            background:#0a0a0a;
            font-family:'Montserrat',sans-serif;
            }

            .login-card{
            width:350px;
            background:#1a1a1a;
            padding:40px;
            border-radius:12px;
            border:1px solid #c9a96e;
            text-align:center;
            }

            .login-card h1{
            color:#c9a96e;
            font-family:'Cinzel',serif;
            }

            .login-card h3{
            color:#ddd;
            margin-bottom:30px;
            }

            input{
            width:100%;
            padding:12px;
            margin-bottom:15px;
            border:none;
            border-radius:5px;
            background:#0a0a0a;
            color:white;
            box-sizing:border-box;
            }

            button{
            width:100%;
            padding:12px;
            background:#c9a96e;
            color:black;
            border:none;
            border-radius:5px;
            font-weight:bold;
            cursor:pointer;
            }

            button:hover
        </style>
    </head>
    <body>
        <div class="login-container">
            <div class="login-card">

        ```
            <h1>Keopi Cafe</h1>
            <h3>Admin Portal</h3>

            <form action="LoginServlet" method="post">

                <input type="text"
                       name="username"
                       placeholder="Username"
                       required>

                <input type="password"
                       name="password"
                       placeholder="Password"
                       required>

                <button type="submit">
                    Login
                </button>

            </form>

        </div>
        ```

        </div>

    </body>
</html>
