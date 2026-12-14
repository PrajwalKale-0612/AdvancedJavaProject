
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Aadhaar Application Form</title>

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

button {
    background: #e31e32;
    color: white;
    border: none;
    padding: 12px 25px;
    border-radius: 4px;
    cursor: pointer;
    font-size: 15px;
}

button:hover {
    background: #bd1527;
}

.reset {
    background: #555;
}

.buttons {
    display: flex;
    justify-content: center;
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

<h2>AADHAAR ENROLMENT</h2>

<form action="saveApplication" method="post">

    <!-- 1. Applicant Information -->
    <h3>1. Applicant Information</h3>

    <div class="form-row">

        <div class="form-group">
            <label>Applicant Type</label>
            <select name="appType" required>
                <option value="">Select Type</option>
                <option value="Resident">Resident</option>
                <option value="NRI">Non-Resident Indian</option>
            </select>
        </div>

        <div class="form-group">
            <label>Pre Enrolment ID</label>
            <input type="text" name="preId"
                   maxlength="20">
        </div>

    </div>

    <div class="form-group">
        <label>Aadhaar Number (For Update)</label>
        <input type="text" name="aNumber"
               maxlength="12" minlength="12"
               pattern="[0-9]{12}"
               inputmode="numeric"
               placeholder="Enter 12 digit dummy number"
               title="Enter exactly 12 digits">
    </div>


    <!-- 2. Update Information -->
    <h3>2. Update Information</h3>

    <div class="options">

        <label><input type="checkbox" name="uType" value="Name"> Name</label>

        <label><input type="checkbox" name="uType" value="Gender"> Gender</label>

        <label><input type="checkbox" name="uType" value="DOB"> Date of Birth</label>

        <label><input type="checkbox" name="uType" value="Address"> Address</label>

        <label><input type="checkbox" name="uType" value="Mobile"> Mobile</label>

        <label><input type="checkbox" name="uType" value="Email"> Email</label>

        <label><input type="checkbox" name="uType" value="Biometric"> Biometric</label>

    </div>


    <!-- 3. Personal Details -->
    <h3>3. Personal Details</h3>

    <div class="form-row">

        <div class="form-group">
            <label>Full Name</label>
            <input type="text" name="fName"
                   required minlength="3" maxlength="100"
                   pattern="[A-Za-z ]{3,100}"
                   title="Enter name using English letters and spaces">
        </div>

        <div class="form-group">
            <label>Gender</label>
            <select name="gender" required>
                <option value="">Select Gender</option>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
                <option value="Transgender">Transgender</option>
            </select>
        </div>

        <div class="form-group">
            <label>Date of Birth</label>
            <input type="date" name="dob" required>
        </div>

        <div class="form-group">
            <label>DOB Status</label>
            <select name="dobStatus" required>
                <option value="">Select</option>
                <option value="Declared">Declared</option>
                <option value="Verified">Verified</option>
            </select>
        </div>

    </div>


    <!-- 4. Address Details -->
    <h3>4. Address Details</h3>

    <div class="form-row">

        <div class="form-group">
            <label>C/O</label>
            <input type="text" name="aCareOf" maxlength="100">
        </div>

        <div class="form-group">
            <label>House Number</label>
            <input type="text" name="aHouseNo" maxlength="30">
        </div>

        <div class="form-group">
            <label>Street</label>
            <input type="text" name="aStreet" maxlength="100">
        </div>

        <div class="form-group">
            <label>Landmark</label>
            <input type="text" name="aLmark" maxlength="100">
        </div>

        <div class="form-group">
            <label>Area / Locality</label>
            <input type="text" name="aArea" maxlength="100">
        </div>

        <div class="form-group">
            <label>City / Village</label>
            <input type="text" name="aCity" maxlength="50">
        </div>

        <div class="form-group">
            <label>Post Office</label>
            <input type="text" name="aPostOff" maxlength="100">
        </div>

        <div class="form-group">
            <label>District</label>
            <input type="text" name="aDist" maxlength="50">
        </div>

        <div class="form-group">
            <label>Sub District</label>
            <input type="text" name="aSDist" maxlength="50">
        </div>

        <div class="form-group">
            <label>State</label>
            <input type="text" name="aState" maxlength="50">
        </div>

        <div class="form-group">
            <label>Mobile Number</label>
            <input type="text" name="aMob"
                   required minlength="10" maxlength="10"
                   pattern="[0-9]{10}"
                   inputmode="numeric"
                   title="Enter exactly 10 digits">
        </div>

        <div class="form-group">
            <label>Email</label>
            <input type="email" name="aEmail" maxlength="100">
        </div>

        <div class="form-group">
            <label>PIN Code</label>
            <input type="text" name="aPin"
                   required minlength="6" maxlength="6"
                   pattern="[0-9]{6}"
                   inputmode="numeric"
                   title="Enter exactly 6 digits">
        </div>

    </div>


    <!-- 5. Family Details -->
    <h3>5. Family Details</h3>

    <div class="form-row">

        <div class="form-group">
            <label>Relation</label>
            <select name="fDRel">
                <option value="">Select Relation</option>
                <option value="Father">Father</option>
                <option value="Mother">Mother</option>
                <option value="Guardian">Guardian</option>
                <option value="Husband">Husband</option>
                <option value="Wife">Wife</option>
            </select>
        </div>

        <div class="form-group">
            <label>Family Member Name</label>
            <input type="text" name="fDName" maxlength="100">
        </div>

    </div>


    <!-- 6. Verification Details -->
    <h3>6. Verification Details</h3>

    <div class="form-group">
        <label>Verification Type</label>
        <select name="verType" required>
            <option value="">Select Verification</option>
            <option value="Document Based">Document Based</option>
            <option value="Introducer Based">Introducer Based</option>
            <option value="HoF Based">Head of Family Based</option>
        </select>
    </div>


    <!-- 7. Document Details -->
    <h3>7. Document Details</h3>

    <div class="form-row">

        <div class="form-group">
            <label>POI - Proof of Identity</label>
            <input type="text" name="dPoi" maxlength="100">
        </div>

        <div class="form-group">
            <label>POA - Proof of Address</label>
            <input type="text" name="dPoa" maxlength="100">
        </div>

        <div class="form-group">
            <label>DOB Proof</label>
            <input type="text" name="dDob" maxlength="100">
        </div>

        <div class="form-group">
            <label>POR - Proof of Relationship</label>
            <input type="text" name="dPor" maxlength="100">
        </div>

    </div>


    <!-- 8. Declaration -->
    <h3>8. Declaration</h3>

    <div class="options">
        <label>
            <input type="checkbox" name="declaration"
                   value="true" required>
            I confirm that the information provided above is correct.
        </label>
    </div>


    <!-- Buttons -->
    <div class="buttons">
        <button type="submit">Submit Application</button>
        <button type="reset" class="reset">Reset</button>
    </div>

</form>

</div>

</body>
</html>
