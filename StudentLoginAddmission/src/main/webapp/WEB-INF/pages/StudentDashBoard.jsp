 
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Dashboard</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #f4f3ff;
}

.navbar {
    background: #7c3aed;
    color: white;
    padding: 18px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.navbar h2 {
    font-size: 23px;
}

.navbar a {
    color: white;
    text-decoration: none;
    background: #6d28d9;
    padding: 10px 18px;
    border-radius: 5px;
}

.container {
    width: 85%;
    margin: 40px auto;
}

.welcome {
    background: white;
    padding: 25px;
    border-radius: 10px;
    margin-bottom: 25px;
    box-shadow: 0 2px 8px #ddd;
}

.welcome h2 {
    color: #7c3aed;
    margin-bottom: 10px;
}

.cards {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
}

.card {
    background: white;
    padding: 25px;
    border-radius: 10px;
    text-align: center;
    box-shadow: 0 2px 8px #ddd;
}

.card h3 {
    color: #7c3aed;
    margin-bottom: 12px;
}

.card a {
    display: inline-block;
    margin-top: 15px;
    background: #7c3aed;
    color: white;
    text-decoration: none;
    padding: 10px 18px;
    border-radius: 5px;
}

.card a:hover, .navbar a:hover {
    background: #5b21b6;
}

@media(max-width: 700px) {
    .cards {
        grid-template-columns: 1fr;
    }
}
</style>
</head>

<body>

<div class="navbar">
    <h2>Student Dashboard</h2>
    <a href="logout">Logout</a>
</div>

<div class="container">

    <div class="welcome">
        <h2>Welcome,  <% HttpSession s1=request.getSession(); out.println(s1.getAttribute("s"));%>!</h2>
        <p>Welcome to your Student Admission Dashboard.</p>
    </div>

    <div class="cards">

        <div class="card">
            <h3>My Profile</h3>
            <p>View your personal information.</p>
            <a href="studentProfile">View Profile</a>
        </div>

        <div class="card">
            <h3>Update Profile</h3>
            <p>Update your student details.</p>
            <a href="editStudentProfile">Update</a>
        </div>

        <div class="card">
            <h3>My Course</h3>
            <p>View your selected course.</p>
            <a href="studentCourse">View Course</a>
        </div>

    </div>

</div>

</body>
</html>