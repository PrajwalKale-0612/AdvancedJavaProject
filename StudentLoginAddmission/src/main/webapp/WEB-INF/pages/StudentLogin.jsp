<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Login</title>

<style>
    * {
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f9;
        margin: 0;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .login-container {
        width: 100%;
        max-width: 400px;
        padding: 30px;
        background-color: white;
        border-radius: 10px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
    }

    h2 {
        text-align: center;
        color: #7c3aed;
        margin-bottom: 25px;
        padding-bottom: 12px;
        border-bottom: 2px solid #7c3aed;
    }

    .form-group {
        margin-bottom: 18px;
    }

    label {
        display: block;
        margin-bottom: 7px;
        font-size: 14px;
        font-weight: bold;
        color: #374151;
    }

    input {
        width: 100%;
        padding: 12px;
        border: 1px solid #d1d5db;
        border-radius: 6px;
        font-size: 14px;
        outline: none;
    }

    input:focus {
        border-color: #7c3aed;
        box-shadow: 0 0 5px rgba(124, 58, 237, 0.2);
    }

    button {
        width: 100%;
        padding: 12px;
        background-color: #7c3aed;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        background-color: #6d28d9;
    }

    .register-link {
        text-align: end;
        margin-top: 18px;
        font-size: 12px;
    }

    .register-link a:hover 
    {
        color:red;
    }
    
</style>
</head>

<body>

    <div class="login-container">

        <h2>Student Login</h2>

        <form action="student-dashboard" method="post">

            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="sEmail"
                       placeholder="Enter your email" required>
            </div>

            <div class="form-group">
                <label>Password</label>
                <input type="password" name="sPass"
                       placeholder="Enter your password" required>
            </div>

            <button type="submit">Login</button>

        </form>

        <div class="register-link">
            <a href="forget-password"><i>Forget password</i></a>
        </div>

    </div>

</body>
</html>