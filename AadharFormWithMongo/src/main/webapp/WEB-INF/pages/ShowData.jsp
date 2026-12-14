<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<style>
<style>
    body {
        font-family: Arial;
        margin: 20px;
        background-color: #f5f5f5;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        table-layout: fixed;
        background-color: white;
    }

    th, td {
        border: 1px solid #ccc;
        padding: 8px 4px;
        text-align: center;
        font-size: 12px;
        overflow-wrap: anywhere;
    }

    th {
        background-color: #dce6f1;
    }

    

    a {
        text-decoration: none;
        color: white;
        background-color: #2878d0;
        padding: 5px;
        border-radius: 4px;
        display: inline-block;
        margin: 2px;
    }
	
    .record-title {
        text-align: center;
        color: #dc3545;
        font-size: 28px;
        font-weight: bold;
        margin-bottom: 20px;
    }
   
    .search-box {
        display: flex;
        gap: 8px;
        margin: 20px 0;
    }

    .search-box input {
        width: 250px;
        padding: 8px;
        border: 1px solid #ccc;
        border-radius: 5px;
        outline: none;
    }

    .search-box input:focus {
        border-color: #0d6efd;
    }

    .search-box button {
        padding: 8px 18px;
        background-color: #0d6efd;
        color: white;
        border: none;
        border-radius: 5px;
        cursor: pointer;
    }

    .search-box button:hover {
        background-color: #0b5ed7;
    }


</style>
<body>
     <h1 class="record-title">Aadhaar Records</h1>
     
     <div class="search-box">

	    <input type="text" name="search" id="search"
	        placeholder="Search Aadhar Record"
	        >
	
	    <button type="submit">Search</button>
    
	</div>
	<table border="1px" id="AadharData">
		<tr>
		    <th>Aadhaar Number</th>
		    <th>Update Type</th>
		    <th>Full Name</th>
		    <th>Gender</th>
		    <th>DOB</th>
		    <th>Mobile</th>
		    <th>Email</th>
		    <th>City</th>
		    <th>PIN Code</th>
		    <th>Action</th>
		</tr>
		<c:forEach items="${temp}" var="e">
				<tr>
					<td>${e.aNumber}</td>
					<td>${e.uType}</td>
					<td>${e.fName}</td>
					<td>${e.gender}</td>
					<td>${e.dob}</td>
					<td>${e.aMob}</td>
					<td>${e.aEmail}</td>
					<td>${e.aCity}</td>
					<td>${e.aPin}</td>
					<td>
						<a href="edit-aadhar/${e.id}" class="btn btn-outline-primary btn-sm">
							<i class="fa-solid fa-pen-to-square"></i>
						</a>
						<a href="delete-aadhar/${e.id}" class="btn btn-outline-danger btn-sm">
							<i class="fa-solid fa-trash"></i>
						</a>
					
					</td>
					
				</tr>
		</c:forEach>
	</table> 
	
</body>
<script>
    document.getElementById("search").addEventListener("keyup", function() {

    let value = this.value.toLowerCase();

    let rows = document.querySelectorAll("#AadharData tr");

    rows.forEach(function(row, index) {

        if(index == 0) return;

        row.style.display = row.innerText.toLowerCase().includes(value)
            ? ""
            : "none";
    });

});
</script>
</html>