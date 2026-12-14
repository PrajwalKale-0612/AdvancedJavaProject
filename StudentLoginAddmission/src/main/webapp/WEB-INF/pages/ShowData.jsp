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
    * {
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f9;
        margin: 0;
        padding: 40px 20px;
    }

    table {
        width: 90%;
        margin: 20px auto;
        border-collapse: collapse;
        background-color: white;
        border-radius: 8px;
        overflow: hidden;
        box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
    }

    th {
        background-color: #2563eb;
        color: white;
        padding: 15px;
        text-align: center;
        font-size: 15px;
    }

    td 
    {
        padding: 13px;
        text-align: center;
         
        color: #333;
        font-size: 14px;
    }
    
    td,th
    {
    	  border: 0.5px solid #d1d5db;
    }

    

    tr:hover {
        background-color: #eaf1ff;
    }

     h1 
     {
        text-align: center;
        color: #7c3aed;
        font-size: 32px;
        font-weight: bold;
        margin-bottom: 25px;
        padding-bottom: 12px;
        border-bottom: 3px solid #7c3aed;
        width: fit-content;
        margin-left: auto;
        margin-right: auto;
        letter-spacing: 1px;
       }
       
       .search-box {
        display: flex;
        justify-content: center;
        align-items: center;
        gap: 10px;
        margin: 25px auto;
    }

    .search-box input {
        width: 300px;
        padding: 12px 15px;
        border: 1px solid #cbd5e1;
        border-radius: 6px;
        font-size: 15px;
        outline: none;
        transition: 0.3s;
    }

    .search-box input:focus 
    {
        border-color: #2563eb;
        box-shadow: 0 0 5px rgba(37, 99, 235, 0.3);
    }

    .search-box button 
    {
        padding: 12px 22px;
        background-color: #2563eb;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 15px;
        cursor: pointer;
        transition: 0.3s;
    }

    .search-box button:hover 
    {
        background-color: #1d4ed8;
    }
    
    .buttonS 
    {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 8px;
  }
    
</style>
<body>
	<h1>Student Records</h1>
	<div class="search-box">

	    <input type="text" name="search" id="search"
	        placeholder="Search Student"
	        >
	
	    <button type="submit">Search</button>
    
	</div>
	<table border="1px" id="StudentInfo">
		<tr>
			<th>Student ID</th>
			<th>Student Name</th>
			<th>Student Email</th>
			<th>Password</th>
			<th>Mobile</th>
			<th>Course</th>
			<th>Action</th>
		</tr>
		
		<c:forEach items="${temp}" var="e" varStatus="count">
			<tr>
				<td>${count.count}</td>
				<td>${e.sName}</td>
				<td>${e.sEmail}</td>
				<td>${e.sPass}</td>
				<td>${e.sMob}</td>
				<td>${e.sCourse}</td>
				<td >
				   <div class="buttonS">
				  
						<a href="edit-student/${e.id}" class="btn btn-outline-primary btn-sm">
							<i class="fa-solid fa-pen-to-square"></i>
						</a>
						
						<a href="delete-student/${e.id}" class="btn btn-outline-danger btn-sm">
							<i class="fa-solid fa-trash"></i>
						</a>
				    </div>	
				</td>
			</tr>
		</c:forEach>
		
		
	</table>
	<script>
		    document.getElementById("search").addEventListener("keyup", function() {
		
		    let value = this.value.toLowerCase();
		
		    let rows = document.querySelectorAll("#StudentInfo tr");
		
		    rows.forEach(function(row, index) {
		
		        if(index == 0) return;
		
		        row.style.display = row.innerText.toLowerCase().includes(value)
		            ? ""
		            : "none";
		    });
		
		});
	</script>
</body>
</html>