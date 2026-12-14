<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Aadhaar Application Form</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
* {
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #f2f4f7;
    margin: 0;
    padding: 20px;
}

.container {
    max-width: 950px;
    margin: auto;
    background: white;
    padding: 25px;
    border-radius: 8px;
    border: 1px solid #ddd;
}

h2 {
    background: #e31e32;
    color: white;
    text-align: center;
    padding: 15px;
    margin: -25px -25px 25px;
    border-radius: 8px 8px 0 0;
}

h3 {
    background: #f1f1f1;
    padding: 10px;
    border-left: 4px solid #e31e32;
    font-size: 17px;
    margin-top: 22px;
}

.form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 15px;
    margin-bottom: 15px;
}

.form-group {
    display: flex;
    flex-direction: column;
    gap: 7px;
}

label {
    font-size: 14px;
    font-weight: bold;
}

input, select {
    width: 100%;
    padding: 10px;
    border: 1px solid #bbb;
    border-radius: 4px;
    font-size: 14px;
}

input:focus, select:focus {
    outline: none;
    border-color: #e31e32;
}

.options {
    display: flex;
    flex-wrap: wrap;
    gap: 15px;
    margin: 12px 0;
}

.options label {
    font-weight: normal;
}

.options input {
    width: auto;
}





.reset {
    background: #555;
}

.buttons 
{
    display:flex;
    justify-content:center;
    gap: 15px;
    margin-top: 25px;
}

@media(max-width: 600px) {
    .form-row {
        grid-template-columns: 1fr;
    }

    .container {
        padding: 15px;
    }

    h2 {
        margin: -15px -15px 20px;
        font-size: 20px;
    }
}
</style>
</head>

<body>

<div class="container">

<h2>AADHAAR ENROLMENT / UPDATE FORM</h2>

<form action="/AadharFormWithMongo/saveUpdateApplication"
      method="post">

    <!-- Applicant Information -->
    <h3>1. Applicant Information</h3>

	<input type="hidden" name="id" value="${temp.id}"/>
    <div class="form-row">
       <div class="form-group"> 	
  		  <label>Applicant Type</label>

		    <select name="appType" required>
		        <option value="">Select Type</option>
		
		        <option value="Resident"
		            ${temp.appType == 'Resident' ? 'selected' : ''}>
		            Resident
		        </option>
		
		        <option value="NRI"
		            ${temp.appType == 'NRI' ? 'selected' : ''}>
		            Non-Resident Indian
		        </option>
		    </select>
	</div>

        <div class="form-group">
            <label>Pre Enrolment ID</label>
            <input type="text" name="preId" value="${temp.preId}">
        </div>
    </div>

    <div class="form-group">
        <label>Aadhaar Number (For Update)</label>
        <input type="text" name="aNumber"
               maxlength="12" inputmode="numeric"
               value="${temp.aNumber}"
               placeholder="Enter dummy number for practice">
    </div>

    <!-- Update Information -->
    <h3>2. Update Information</h3>

    <div class="options">

		    <div class="options">

			    <label>
			        <input type="checkbox" name="uType" value="Name"
			        ${temp.uType.contains('Name') ? 'checked' : ''}>
			        Name
			    </label>
			
			    <label>
			        <input type="checkbox" name="uType" value="Gender"
			        ${temp.uType.contains('Gender') ? 'checked' : ''}>
			        Gender
			    </label>
			
			    <label>
			        <input type="checkbox" name="uType" value="DOB"
			        ${temp.uType.contains('DOB') ? 'checked' : ''}>
			        Date of Birth
			    </label>
			
			    <label>
			        <input type="checkbox" name="uType" value="Address"
			        ${temp.uType.contains('Address') ? 'checked' : ''}>
			        Address
			    </label>
			
			    <label>
			        <input type="checkbox" name="uType" value="Mobile"
			        ${temp.uType.contains('Mobile') ? 'checked' : ''}>
			        Mobile
			    </label>
			
			    <label>
			        <input type="checkbox" name="uType" value="Email"
			        ${temp.uType.contains('Email') ? 'checked' : ''}>
			        Email
			    </label>
			
			    <label>
			        <input type="checkbox" name="uType" value="Biometric"
			        ${temp.uType.contains('Biometric') ? 'checked' : ''}>
			        Biometric
			    </label>

		</div>
	</div>

    <!-- Personal Details -->
    <h3>3. Personal Details</h3>

    <div class="form-row">
        <div class="form-group">
            <label>Full Name</label>
            <input type="text" name="fName"  value="${temp.fName}" required>
        </div>

        <div class="form-group">
			    <label>Gender</label>
			
			    <select name="gender" required>
			        <option value="">Select Gender</option>
			
			        <option value="Male" ${temp.gender == 'Male' ? 'selected' : ''}>
			            Male
			        </option>
			
			        <option value="Female" ${temp.gender == 'Female' ? 'selected' : ''}>
			            Female
			        </option>
			
			        <option value="Transgender" ${temp.gender == 'Transgender' ? 'selected' : ''}>
			            Transgender
			        </option>
			    </select>
		</div>
</div>

        <div class="form-group">
            <label>Date of Birth</label>
            <input type="date" value="${temp.dob}" name="dob">
        </div>

        <div class="form-group">
		    <label>DOB Status</label>
		
		    <select name="dobStatus">
		        <option value="">Select</option>
		
		        <option value="Declared" ${temp.dobStatus == 'Declared' ? 'selected' : ''}>
		            Declared
		        </option>
		
		        <option value="Verified" ${temp.dobStatus == 'Verified' ? 'selected' : ''}>
		            Verified
		        </option>
		    </select>
	</div>
    
	
    <!-- Address -->
    <h3>4. Address Details</h3>

    <div class="form-row">
        <div class="form-group">
            <label>C/O</label>
            <input type="text" name="aCareOf" value="${temp.aCareOf}">
        </div>

        <div class="form-group">
            <label>House Number</label>
            <input type="text" name="aHouseNo" value="${temp.aHouseNo}">
        </div>

        <div class="form-group">
            <label>Street</label>
            <input type="text" name="aStreet" value="${temp.aStreet}">
        </div>

        <div class="form-group">
            <label>Landmark</label>
            <input type="text" name="aLmark" value="${temp.aLmark}">
        </div>

        <div class="form-group">
            <label>Area / Locality</label>
            <input type="text" name="aArea" value="${temp.aArea}">
        </div>

        <div class="form-group">
            <label>City / Village</label>
            <input type="text" name="aCity" value="${temp.aCity}">
        </div>

        <div class="form-group">
            <label>Post Office</label>
            <input type="text" name="aPostOff" value="${temp.aPostOff}">
        </div>

        <div class="form-group">
            <label>District</label>
            <input type="text" name="aDist" value="${temp.aDist}">
        </div>

        <div class="form-group">
            <label>Sub District</label>
            <input type="text" name="aSDist" value="${temp.aSDist}">
        </div>

        <div class="form-group">
            <label>State</label>
            <input type="text" name="aState" value="${temp.aState}">
        </div>
    
	

        <div class="form-group">
            <label>Mobile Number</label>
            <input type="text" name="aMob" value="${temp.aMob}" maxlength="10">
        </div>

        <div class="form-group">
            <label>Email</label>
            <input type="email" value="${temp.aEmail}" name="aEmail">
        </div>

        <div class="form-group">
            <label>PIN Code</label>
            <input type="text" name="aPin" value="${temp.aPin}" maxlength="6">
        </div>
    </div>
   
	
	

    <!-- Family Details -->
    <h3>5. Family Details</h3>

    <div class="form-row">
	    <div class="form-group">
	        <label>Relation</label>
	
	        <select name="fDRel">
	            <option value="">Select Relation</option>
	
	            <option value="Father" ${temp.fDRel == 'Father' ? 'selected' : ''}>Father</option>
	
	            <option value="Mother" ${temp.fDRel == 'Mother' ? 'selected' : ''}>Mother</option>
	
	            <option value="Guardian" ${temp.fDRel == 'Guardian' ? 'selected' : ''}>Guardian</option>
	
	            <option value="Husband" ${temp.fDRel == 'Husband' ? 'selected' : ''}>Husband</option>
	
	            <option value="Wife" ${temp.fDRel == 'Wife' ? 'selected' : ''}>Wife</option>
	        </select>
	    </div>
	</div>
        <div class="form-group">
            <label>Family Member Name</label>
            <input type="text" name="fDName" value="${temp.fDName}">
        </div>
    </div>

    <!-- Verification -->
    <h3>6. Verification Details</h3>

		<div class="form-group">
		    <label>Verification Type</label>
		
		    <select name="verType">
		        <option value="">Select Verification</option>
		
		        <option value="Document Based"
		            ${temp.verType == 'Document Based' ? 'selected' : ''}>
		            Document Based
		        </option>
		
		        <option value="Introducer Based"
		            ${temp.verType == 'Introducer Based' ? 'selected' : ''}>
		            Introducer Based
		        </option>
		
		        <option value="HoF Based"
		            ${temp.verType == 'HoF Based' ? 'selected' : ''}>
		            Head of Family Based
		        </option>
		    </select>
		</div>

    <!-- Documents -->
    <h3>7. Document Details</h3>

    <div class="form-row">
        <div class="form-group">
            <label>POI - Proof of Identity</label>
            <input type="text" name="dPoi" value="${temp.dPoi}">
        </div>

        <div class="form-group">
            <label>POA - Proof of Address</label>
            <input type="text" name="dPoa" value="${temp.dPoa}">
        </div>

        <div class="form-group">
            <label>DOB Proof</label>
            <input type="text" name="dDob" value="${temp.dDob}">
        </div>

        <div class="form-group">
            <label>POR - Proof of Relationship</label>
            <input type="text" name="dPor" value="${temp.dPor}">
        </div>
    </div>

    <!-- Declaration -->
    <h3>8. Declaration</h3>

    <div class="options">
        <label>
            <input type="checkbox" name="declaration" value="${temp.declaration}" required>
            I confirm that the information provided above is correct.
        </label>
    </div>

    <div class="buttons">
        <button type="submit" class="btn btn-outline-primary">Update Application</button>
    </div>
</form>

</div>
</body>
</html>
