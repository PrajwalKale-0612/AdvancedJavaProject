<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Admission Form</title>

<style>
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: Arial, sans-serif;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(135deg, #141e30, #243b55, #4776a8);
}

.container {
    width: 320px;
    padding: 15px;
    background: #ffffff;
    border-radius: 15px;
    box-shadow: 0 15px 35px rgba(0,0,0,0.4),
                0 5px 10px rgba(0,0,0,0.2);
}

h2 {
    text-align: center;
    color: #243b55;
    margin-bottom: 8px;
}

.subtitle {
    text-align: center;
    color: #777;
    font-size: 13px;
    margin-bottom: 25px;
}

.form-group {
    margin-bottom: 10px;
}

label {
    display: block;
    margin-bottom: 4px;
    font-size: 10px;
    font-weight: bold;
    color: #333;
}

input, select {
    width: 100%;
    padding: 11px;
    border: 1px solid #ccc;
    border-radius: 7px;
    outline: none;
    font-size: 10px;
}

input:focus, select:focus {
    border-color: #4776a8;
    box-shadow: 0 0 5px rgba(71,118,168,0.3);
}

button {
    width: 100%;
    padding: 12px;
    background: linear-gradient(135deg, #243b55, #4776a8);
    color: white;
    border: none;
    border-radius: 7px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    margin-top: 5px;
}

button:hover {
    background: #141e30;
    transform: translateY(-2px);
}

</style>
</head>

<body>

<div class="container">

    <h2>Student Admission</h2>
    <p class="subtitle">Register for your academic journey</p>

    <form action="RegisterStudent" method="post">

        <div class="form-group">
            <label>Student Name</label>
            <input type="text" name="sName"
                   placeholder="Enter student name" required>
        </div>

        <div class="form-group">
            <label>Email Address</label>
            <input type="email" name="sEmail"
                   placeholder="Enter email address" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="sPass"
                   placeholder="Enter password" required>
        </div>

        <div class="form-group">
            <label>Mobile Number</label>
            <input type="tel" name="sMob"
                   placeholder="Enter mobile number"
                   pattern="[0-9]{10}" maxlength="10" required>
        </div>

        <div class="form-group">
            <label>Course</label>
            <select name="sCourse" required>
                <option value="">Select Course</option>
                <option value="BCA">BCA</option>
                <option value="BSc CS">BSc Computer Science</option>
                <option value="BBA">BBA</option>
                <option value="MCA">MCA</option>
                <option value="MBA">MBA</option>
            </select>
        </div>

        <button type="submit">Submit Admission</button>

    </form>

</div>

</body>
</html>