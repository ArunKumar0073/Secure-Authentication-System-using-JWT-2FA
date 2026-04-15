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
    <title>Login - Indris</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        /* Dashboard jaisi font family */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #ffffff;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* Dashboard jaisa card style */
        .login-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 40px;
            width: 100%;
            max-width: 420px;
            color: #222;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            text-align: center;
            
    background: #ffffff;
    border-radius: 20px;
    padding: 40px;
    width: 100%;
    max-width: 420px;
    color: #222;
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.15);  /* ← sirf yeh add karo */
    text-align: center;
}
        

        /* Dashboard jaisa heading */
        .login-card h3 {
            font-weight: 700;
            font-size: 28px;
            color: #222;
            font-style: oblique;
            margin-bottom: 4px;
        }

        .login-card p {
            color: #555;
            font-size: 14px;
        }

        /* Dashboard jaisa input */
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
            box-shadow: none;
            background: #efefef;
            color: #222;
        }

        .input-group-text {
            background: #f5f5f5;
            border: none;
            color: #4285f4;
        }

        /* Dashboard jaisa button */
        .btn-login {
            background: #222;
            color: #fff;
            font-weight: 600;
            border-radius: 10px;
            padding: 12px;
            transition: 0.3s;
            border: none;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            font-size: 15px;
        }
        .btn-login:hover {
            background: #4285f4;
            color: #fff;
        }

        /* Dashboard jaisa link */
        .link {
            color: #4285f4;
            text-decoration: none;
            font-size: 14px;
        }
        .link:hover { text-decoration: underline; }

        /* Remember me / forgot password text */
        .small-text {
            color: #555;
            font-size: 14px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        label {
            color: #555;
            font-size: 14px;
        }

        .alert { border-radius: 10px; font-size: 14px; }
    </style>
</head>
<body>

<div class="login-card">
    <!-- Dashboard jaisa brand name -->
    <h3 class="mb-1">Indris</h3>
    <p class="mb-4">Sign in to continue</p>

    <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-danger py-2"><%= request.getAttribute("error") %></div>
    <% } %>
    <% if (request.getAttribute("success") != null) { %>
        <div class="alert alert-success py-2"><%= request.getAttribute("success") %></div>
    <% } %>

    <form method="post" action="login">
        <div class="mb-3 input-group">
            <span class="input-group-text"><i class="fa fa-user"></i></span>
            <input type="text" name="username" class="form-control"
                   placeholder="Username" required autofocus>
        </div>
        <div class="mb-3 input-group">
            <span class="input-group-text"><i class="fa fa-lock"></i></span>
            <input type="password" name="password" class="form-control"
                   placeholder="Password" required>
        </div>
        <div class="d-flex justify-content-between mb-3">
            <div class="small-text">
                <input type="checkbox" id="remember">
                <label for="remember">Remember me</label>
            </div>
            <a href="#" class="link">Forgot password?</a>
        </div>
        <button type="submit" class="btn btn-login w-100">Login</button>
    </form>

    <p class="mt-4 small-text">
        Don't have an account?
        <a href="register" class="link">Create one</a>
    </p>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>