<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Add Project</title>
<script src="https://cdn.tailwindcss.com"></script>

<style>
.error-text{
    color:red;
    font-size:12px;
    display:none;
}
</style>

<script>
function showError(el,id){
    el.classList.add("border-red-500");
    document.getElementById(id).style.display="block";
}

function clearError(el,id){
    el.classList.remove("border-red-500");
    document.getElementById(id).style.display="none";
}

function validateForm(){

    let f = document.forms["projectForm"];
    let valid = true;

    let emailRegex=/^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    // REQUIRED TEXT FIELDS
    ["projectName","manager","client","architectName","installerName"].forEach(name=>{
        if(f[name].value.trim()===""){
            showError(f[name],name+"Error");
            valid=false;
        }else{
            clearError(f[name],name+"Error");
        }
    });

    // PHONE VALIDATION
    ["architectPhone","installerPhone"].forEach(name=>{
        if(f[name].value && !/^\d{10}$/.test(f[name].value)){
            showError(f[name],name+"Error");
            valid=false;
        }else{
            clearError(f[name],name+"Error");
        }
    });

    // EMAIL VALIDATION
    ["architectEmail","installerEmail"].forEach(name=>{
        if(f[name].value && !emailRegex.test(f[name].value)){
            showError(f[name],name+"Error");
            valid=false;
        }else{
            clearError(f[name],name+"Error");
        }
    });

    // DATE CHECK
    let start = new Date(f.startDate.value);
    let end = new Date(f.endDate.value);

    if(f.startDate.value && f.endDate.value && end < start){
        showError(f.endDate,"dateError");
        valid=false;
    }else{
        clearError(f.endDate,"dateError");
    }

    return valid;
}
</script>
</head>

<body class="bg-gray-100 p-6">

<div class="bg-white p-6 rounded shadow">

<h2 class="text-xl font-bold mb-4">Project Details</h2>

<form name="projectForm" action="<%= request.getContextPath() %>/addproject" method="post" onsubmit="return validateForm()">

<!-- GENERAL -->
<div class="grid grid-cols-2 gap-4">

<div>
<label>Project Name*</label>
<input type="text" name="projectName" class="w-full border p-2 rounded">
<p id="projectNameError" class="error-text">Required</p>
</div>

<div>
<label>Project Type</label>
<select name="projectType" class="w-full border p-2 rounded">
<option>Interior</option>
<option>Exterior</option>
</select>
</div>

<div>
<label>Start Date</label>
<input type="date" name="startDate" class="w-full border p-2 rounded">
</div>

<div>
<label>End Date</label>
<input type="date" name="endDate" class="w-full border p-2 rounded">
<p id="dateError" class="error-text">Invalid date</p>
</div>

<div>
<label>Manager*</label>
<input type="text" name="manager" class="w-full border p-2 rounded">
<p id="managerError" class="error-text">Required</p>
</div>

<div>
<label>Estimated Value</label>
<input type="number" name="estimatedValue" class="w-full border p-2 rounded">
</div>

</div>

<!-- ADDRESS -->
<div class="mt-4">
<label>Address</label>
<textarea name="address" class="w-full border p-2 rounded"></textarea>
</div>

<div class="grid grid-cols-2 gap-4 mt-4">
<div>
<label>Pincode</label>
<input type="text" name="pincode" class="w-full border p-2 rounded">
</div>

<div>
<label>City</label>
<input type="text" name="city" class="w-full border p-2 rounded">
</div>
</div>

<!-- CLIENT -->
<h3 class="mt-6 font-bold">Client Details</h3>

<div class="grid grid-cols-2 gap-4">

<!-- CLIENT NAME -->
<div>
<label>Client Name*</label>
<input type="text" name="client" class="w-full border p-2 rounded">
<p id="clientError" class="error-text">Required</p>
</div>

<!-- CLIENT TYPE -->
<div>
<label>Client Type</label>
<select name="clientType" class="w-full border p-2 rounded">
<option>Residential</option>
<option>Commercial</option>
</select>
</div>

<!-- CLIENT EMAIL -->
<div>
<label>Client Email</label>
<input type="email" name="clientEmail" class="w-full border p-2 rounded">
<p id="clientEmailError" class="error-text">Invalid Email</p>
</div>

<!-- CLIENT PHONE -->
<div>
<label>Client Phone</label>
<input type="text" name="clientPhone" class="w-full border p-2 rounded">
<p id="clientPhoneError" class="error-text">10 digit number required</p>
</div>

</div>

<!-- ARCHITECT -->
<h3 class="mt-6 font-bold">Architect Details</h3>

<div class="grid grid-cols-2 gap-4">
<div>
<label>Architect Name*</label>
<input type="text" name="architectName" class="w-full border p-2 rounded">
<p id="architectNameError" class="error-text">Required</p>
</div>

<div>
<label>Company Name</label>
<input type="text" name="companyName" class="w-full border p-2 rounded">
</div>

<div>
<label>Architect Phone</label>
<input type="text" name="architectPhone" class="w-full border p-2 rounded">
<p id="architectPhoneError" class="error-text">Invalid</p>
</div>

<div>
<label>Architect Email</label>
<input type="email" name="architectEmail" class="w-full border p-2 rounded">
<p id="architectEmailError" class="error-text">Invalid</p>
</div>
</div>

<!-- INSTALLATION -->
<h3 class="mt-6 font-bold">Installation</h3>

<div class="grid grid-cols-2 gap-4">
<div>
<label>Installation Start</label>
<input type="date" name="installationStartDate" class="w-full border p-2 rounded">
</div>

<div>
<label>Installation End</label>
<input type="date" name="installationEndDate" class="w-full border p-2 rounded">
</div>

<div>
<label>Status</label>
<select name="installationStatus" class="w-full border p-2 rounded">
<option>Pending</option>
<option>In Progress</option>
<option>Completed</option>
</select>
</div>
</div>

<!-- INSTALLER -->
<h3 class="mt-6 font-bold">Installer</h3>

<div class="grid grid-cols-2 gap-4">
<div>
<label>Installer Name*</label>
<input type="text" name="installerName" class="w-full border p-2 rounded">
<p id="installerNameError" class="error-text">Required</p>
</div>

<div>
<label>Company</label>
<input type="text" name="installerCompany" class="w-full border p-2 rounded">
</div>

<div>
<label>Phone</label>
<input type="text" name="installerPhone" class="w-full border p-2 rounded">
<p id="installerPhoneError" class="error-text">Invalid</p>
</div>

<div>
<label>Email</label>
<input type="email" name="installerEmail" class="w-full border p-2 rounded">
<p id="installerEmailError" class="error-text">Invalid</p>
</div>
</div>

<!-- STATUS -->
<div class="mt-4">
<label>Project Status</label>
<select name="status" class="w-full border p-2 rounded">
<option>Pending</option>
<option>In Progress</option>
<option>Completed</option>
</select>
</div>

<!-- BUTTON -->
<button class="mt-6 bg-indigo-600 text-white px-6 py-2 rounded">
Create Project
</button>

</form>

</div>

</body>
</html>