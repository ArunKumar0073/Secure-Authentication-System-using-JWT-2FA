<%@ page contentType="text/html;charset=UTF-8" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Create Account - Indris</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #ffffff;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .register-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 40px;
            width: 100%;
            max-width: 420px;
            color: #222;
            box-shadow: 0 8px 32px rgba(0,0,0,0.15);
            text-align: center;
        }

        .register-card h3 {
            font-weight: 700;
            font-size: 28px;
            color: #222;
            font-style: oblique;
            margin-bottom: 4px;
        }

        .register-card p {
            color: #555;
            font-size: 14px;
        }

        .form-control {
            background: #f5f5f5;
            border: none;
            color: #222;
            border-radius: 10px;
            padding: 12px 15px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            font-size: 14px;
        }
        .form-control::placeholder { color: #888; }
        .form-control:focus {
            box-shadow: 0 0 0 3px rgba(66,133,244,0.15);
            background: #efefef;
            color: #222;
            outline: none;
            border: none;
        }

        .input-group-text {
            background: #f5f5f5;
            border: none;
            color: #4285f4;
        }

        .btn-register {
            background: #222;
            color: #fff;
            font-weight: 600;
            border-radius: 10px;
            padding: 12px;
            transition: 0.3s;
            border: none;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            font-size: 15px;
            width: 100%;
        }
        .btn-register:hover {
            background: #4285f4;
            color: #fff;
        }

        .link {
            color: #4285f4;
            text-decoration: none;
            font-size: 14px;
        }
        .link:hover { text-decoration: underline; }

        .small-text {
            color: #555;
            font-size: 14px;
        }

        .alert { border-radius: 10px; font-size: 14px; }
    </style>
</head>
<body>

<div class="register-card">

    <h3 class="mb-1">Indris</h3>
    <p class="mb-4">Create your account</p>

    <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-danger py-2">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form method="post" action="register">
        <div class="mb-3 input-group">
            <span class="input-group-text"><i class="fa fa-user"></i></span>
            <input type="text" name="username" class="form-control"
                   placeholder="Enter username" required autofocus>
        </div>
        <div class="mb-3 input-group">
            <span class="input-group-text"><i class="fa fa-envelope"></i></span>
            <input type="email" name="email" class="form-control"
                   placeholder="Enter email address" required>
        </div>
        <div class="mb-4 input-group">
            <span class="input-group-text"><i class="fa fa-lock"></i></span>
            <input type="password" name="password" class="form-control"
                   placeholder="Create strong password" required minlength="6">
        </div>
        <button type="submit" class="btn-register">Register</button>
    </form>

    <p class="mt-4 mb-0 small-text">
        Already have an account?
        <a href="login" class="link">Login here</a>
    </p>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>