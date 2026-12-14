
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reset Password</title>

<style>
    * {
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background: #f4f6f9;
        margin: 0;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .container {
        width: 100%;
        max-width: 400px;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    }

    h2 {
        text-align: center;
        color: #7c3aed;
        border-bottom: 2px solid #7c3aed;
        padding-bottom: 12px;
        margin-bottom: 25px;
    }

    .form-group {
        margin-bottom: 18px;
    }

    label {
        display: block;
        margin-bottom: 7px;
        font-weight: bold;
        color: #374151;
    }

    input {
        width: 100%;
        padding: 12px;
        border: 1px solid #d1d5db;
        border-radius: 6px;
        outline: none;
    }

    input:focus {
        border-color: #7c3aed;
    }

    button {
        width: 100%;
        padding: 12px;
        background: #7c3aed;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 15px;
        cursor: pointer;
    }

    button:hover {
        background: #6d28d9;
    }
</style>
</head>

<body>

<div class="container">

    <h2>Reset Password</h2>

    <form action="resetPassword" method="post">

        <div class="form-group">
            <label>Registered Email</label>
            <input type="email" name="sEmail" value="${temp}"
                   placeholder="Enter registered email" required>
        </div>

        <div class="form-group">
            <label>New Password</label>
            <input type="password" name="nPass" value="${temp1}"
                   placeholder="Enter new password"
                   minlength="7" maxlength="20" required>
        </div>

        <div class="form-group">
            <label>Confirm Password</label>
            <input type="password" name="cPass"
                   placeholder="Confirm new password"
                   minlength="7" maxlength="20" required>
        </div>

        <button type="submit">Update Password</button>

    </form>

</div>

</body>
</html>
