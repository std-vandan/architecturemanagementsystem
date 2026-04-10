<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<title>Edit Project</title>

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

    ["projectName","manager","client","architectName","installerName"].forEach(name=>{
        if(f[name].value.trim()===""){
            showError(f[name],name+"Error");
            valid=false;
        }else clearError(f[name],name+"Error");
    });

    ["architectPhone","installerPhone"].forEach(name=>{
        if(f[name].value && !/^\d{10}$/.test(f[name].value)){
            showError(f[name],name+"Error");
            valid=false;
        }else clearError(f[name],name+"Error");
    });

    ["architectEmail","installerEmail"].forEach(name=>{
        if(f[name].value && !emailRegex.test(f[name].value)){
            showError(f[name],name+"Error");
            valid=false;
        }else clearError(f[name],name+"Error");
    });

    let start = new Date(f.startDate.value);
    let end = new Date(f.endDate.value);

    if(f.startDate.value && f.endDate.value && end < start){
        showError(f.endDate,"dateError");
        valid=false;
    }else clearError(f.endDate,"dateError");

    return valid;
}
</script>

</head>

<body class="bg-gray-100 p-6">

<%
com.ams.model.Project p = (com.ams.model.Project)request.getAttribute("project");
%>

<div class="max-w-5xl mx-auto bg-white p-6 rounded-xl shadow">

<h2 class="text-2xl font-bold mb-6 text-gray-700">Edit Project</h2>

<form name="projectForm" action="updateproject" method="post" onsubmit="return validateForm()">

<input type="hidden" name="id" value="<%=p.getId()%>">

<!-- BASIC INFO -->
<div class="grid grid-cols-2 gap-4">

<div>
<label class="font-medium">Project Name</label>
<input type="text" name="projectName" value="<%=p.getProjectName()%>" class="w-full border p-2 rounded">
<p id="projectNameError" class="error-text">Required</p>
</div>

<div>
<label class="font-medium">Manager</label>
<input type="text" name="manager" value="<%=p.getManager()%>" class="w-full border p-2 rounded">
<p id="managerError" class="error-text">Required</p>
</div>

<div>
<label class="font-medium">Client</label>
<input type="text" name="client" value="<%=p.getClient()%>" class="w-full border p-2 rounded">
<p id="clientError" class="error-text">Required</p>
</div>

<div>
<label class="font-medium">Status</label>
<select name="status" class="w-full border p-2 rounded">
    <option <%=p.getStatus().equals("Pending")?"selected":""%>>Pending</option>
    <option <%=p.getStatus().equals("In Progress")?"selected":""%>>In Progress</option>
    <option <%=p.getStatus().equals("Completed")?"selected":""%>>Completed</option>
</select>
</div>

<div>
<label class="font-medium">Start Date</label>
<input type="date" name="startDate" value="<%=p.getStartDate()%>" class="w-full border p-2 rounded">
</div>

<div>
<label class="font-medium">End Date</label>
<input type="date" name="endDate" value="<%=p.getEndDate()%>" class="w-full border p-2 rounded">
<p id="dateError" class="error-text">End date must be after start</p>
</div>

</div>

<!-- ARCHITECT -->
<h3 class="mt-8 text-lg font-semibold text-gray-700">Architect Details</h3>

<div class="grid grid-cols-2 gap-4 mt-2">

<div>
<label>Architect Name</label>
<input type="text" name="architectName" value="<%=p.getArchitectName()%>" class="w-full border p-2 rounded">
<p id="architectNameError" class="error-text">Required</p>
</div>

<div>
<label>Company</label>
<input type="text" name="companyName" value="<%=p.getCompanyName()%>" class="w-full border p-2 rounded">
</div>

<div>
<label>Phone</label>
<input type="text" name="architectPhone" value="<%=p.getArchitectPhone()%>" class="w-full border p-2 rounded">
</div>

<div>
<label>Email</label>
<input type="email" name="architectEmail" value="<%=p.getArchitectEmail()%>" class="w-full border p-2 rounded">
</div>

</div>

<!-- INSTALLATION -->
<h3 class="mt-8 text-lg font-semibold text-gray-700">Installation</h3>

<div class="grid grid-cols-2 gap-4 mt-2">

<div>
<label>Start Date</label>
<input type="date" name="installationStartDate" value="<%=p.getInstallationStartDate()%>" class="w-full border p-2 rounded">
</div>

<div>
<label>End Date</label>
<input type="date" name="installationEndDate" value="<%=p.getInstallationEndDate()%>" class="w-full border p-2 rounded">
</div>

<div>
<label>Status</label>
<select name="installationStatus" class="w-full border p-2 rounded">
    <option <%=p.getInstallationStatus().equals("Pending")?"selected":""%>>Pending</option>
    <option <%=p.getInstallationStatus().equals("In Progress")?"selected":""%>>In Progress</option>
    <option <%=p.getInstallationStatus().equals("Completed")?"selected":""%>>Completed</option>
</select>
</div>

</div>

<!-- INSTALLER -->
<h3 class="mt-8 text-lg font-semibold text-gray-700">Installer Details</h3>

<div class="grid grid-cols-2 gap-4 mt-2">

<div>
<label>Installer Name</label>
<input type="text" name="installerName" value="<%=p.getInstallerName()%>" class="w-full border p-2 rounded">
<p id="installerNameError" class="error-text">Required</p>
</div>

<div>
<label>Company</label>
<input type="text" name="installerCompany" value="<%=p.getInstallerCompany()%>" class="w-full border p-2 rounded">
</div>

<div>
<label>Phone</label>
<input type="text" name="installerPhone" value="<%=p.getInstallerPhone()%>" class="w-full border p-2 rounded">
</div>

<div>
<label>Email</label>
<input type="email" name="installerEmail" value="<%=p.getInstallerEmail()%>" class="w-full border p-2 rounded">
</div>

</div>

<!-- BUTTONS -->
<div class="mt-8 flex gap-4">

<button class="bg-green-600 hover:bg-green-700 text-white px-6 py-2 rounded">
Update Project
</button>

<a href="dashboard" class="bg-gray-500 hover:bg-gray-600 text-white px-6 py-2 rounded">
Cancel
</a>

</div>

</form>

</div>

</body>
</html>