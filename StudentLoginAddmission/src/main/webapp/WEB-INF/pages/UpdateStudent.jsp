<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<style>
 
    * {
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f9;
        margin: 0;
        padding: 10px;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .container {
        width: 100%;
        max-width: 450px;
        padding: 20px 25px;
        background-color: white;
        border-radius: 10px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
    }

    h2 {
        text-align: center;
        color: #7c3aed;
        font-size: 25px;
        margin: 0 0 18px;
        padding-bottom: 10px;
        border-bottom: 2px solid #7c3aed;
    }

    .form-group {
        margin-bottom: 10px;
    }

    label 
    {
        display: block;
        margin-bottom: 5px;
        font-size: 14px;
        font-weight: bold;
        color: #374151;
    }

    input, select 
    {
        width: 100%;
        padding: 9px 12px;
        border: 1px solid #d1d5db;
        border-radius: 6px;
        font-size: 10px;
        outline: none;
        background-color: white;
        transition: 0.3s;
    }

    input:focus, select:focus {
        border-color: #7c3aed;
        box-shadow: 0 0 5px rgba(124, 58, 237, 0.2);
    }

    button {
        width: 100%;
        padding: 7px;
        margin-top: 5px;
        background-color: #7c3aed;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 12px;
        font-weight: bold;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        background-color: #6d28d9;
    }

    @media (max-width: 500px) {
        body {
            align-items: flex-start;
        }

        .container {
            padding: 18px;
        }
    }

</style>
<body>
	<div class="container">

    <h2>Update Student Admission</h2>

    <form action="/StudentLoginAddmission/updateStudentData" method="post">

        <input type="hidden" name="id" value="${temp.id}" required>
		
        <div class="form-group">
            <label>Student Name</label>
            <input type="text" name="sName" value="${temp.sName}"
                   placeholder="Enter student name" required>
        </div>

        <div class="form-group">
            <label>Email Address</label>
            <input type="email" name="sEmail" value="${temp.sEmail}"
                   placeholder="Enter email address" readonly>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="sPass" value="${temp.sPass}"
                   placeholder="Enter password" readonly>
        </div>

        <div class="form-group">
            <label>Mobile Number</label>
            <input type="tel" name="sMob" value="${temp.sMob}"
                   placeholder="Enter mobile number"
                   pattern="[0-9]{10}" maxlength="10" required>
        </div>

        <div class="form-group">
            <label>Course</label>
            <select name="sCourse" required>
                <option value="">Select Course</option>
                <option value="BCA" ${temp.sCourse == 'BCA' ? 'selected' : ''}>
		            BCA
		        </option>
		        
		        <option value="BSc Computer Science" ${temp.sCourse == 'BSc Computer Science' ? 'selected' : ''}>
		            BSc Computer Science
		        </option>
		        
		        <option value="BBA" ${temp.sCourse == 'BBA' ? 'selected' : ''}>
		            BBA
		        </option>
		        
		        <option value="MCA" ${temp.sCourse == 'MCA' ? 'selected' : ''}>
		            MCA
		        </option>
		        
		        <option value="MBA" ${temp.sCourse == 'MBA' ? 'selected' : ''}>
		            MBA
		        </option>
		        
            </select>
        </div>

        <button type="submit">Submit Admission</button>

    </form>

</div>
</body>
</html>