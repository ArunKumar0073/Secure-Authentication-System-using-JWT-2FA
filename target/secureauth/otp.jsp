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
    <title>OTP Verification - Indris</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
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

        .login-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 40px;
            width: 100%;
            max-width: 420px;
            color: #222;
            box-shadow: 0 8px 32px rgba(0,0,0,0.15);
            text-align: center;
        }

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

        .form-control {
            background: #f5f5f5;
            border: none;
            color: #222;
            border-radius: 10px;
            padding: 12px 15px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            font-size: 2rem;
            letter-spacing: 0.7rem;
            text-align: center;
            font-weight: 600;
        }
        .form-control::placeholder { color: #aaa; }
        .form-control:focus {
            box-shadow: 0 0 0 3px rgba(66,133,244,0.15);
            background: #efefef;
            color: #222;
            outline: none;
            border: none;
        }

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
            width: 100%;
        }
        .btn-login:hover {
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
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        #timer {
            font-weight: 700;
            color: #4285f4;
        }
        #timer.warn  { color: #f59e0b; }
        #timer.danger { color: #ef4444; }

        .alert { border-radius: 10px; font-size: 14px; }

        .icon-circle {
            width: 60px;
            height: 60px;
            background: #f5f5f5;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px auto;
            font-size: 26px;
        }
    </style>
</head>
<body>

<div class="login-card">

    <div class="icon-circle">
        <i class="fa fa-envelope" style="color:#4285f4;"></i>
    </div>

    <h3 class="mb-1">Indris</h3>
    <p class="mb-4">Enter the 6-digit code sent to your email</p>

    <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-danger py-2"><%= request.getAttribute("error") %></div>
    <% } %>

    <form method="post" action="otp">
        <div class="mb-3">
            <input type="text" name="otp" class="form-control"
                   maxlength="6" pattern="[0-9]{6}"
                   placeholder="······" required autofocus
                   autocomplete="one-time-code"
                   oninput="this.value = this.value.replace(/[^0-9]/g, '')">
        </div>
        <button type="submit" class="btn-login">Verify OTP</button>
    </form>

    <p class="mt-3 small-text">
        Code expires in: <span id="timer">5:00</span>
    </p>
    <p class="mt-2">
        <a href="login" class="link">← Back to Login</a>
    </p>

</div>

<script>
    let seconds = 300;
    const timerEl = document.getElementById('timer');
    const interval = setInterval(() => {
        seconds--;
        const m = Math.floor(seconds / 60);
        const s = seconds % 60;
        timerEl.textContent = m + ':' + (s < 10 ? '0' : '') + s;

        timerEl.className = '';
        if (seconds <= 180) timerEl.classList.add('warn');
        if (seconds <= 60)  timerEl.classList.add('danger');

        if (seconds <= 0) {
            clearInterval(interval);
            timerEl.textContent = 'Expired';
            timerEl.className = 'danger';
        }
    }, 1000);
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>