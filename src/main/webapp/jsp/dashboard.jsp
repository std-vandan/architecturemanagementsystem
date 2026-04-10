<%@ page import="java.util.List" %>
<%@ page import="com.ams.model.Project" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Dashboard</title>

<script src="https://cdn.tailwindcss.com"></script>

<script>
function searchProject(){

let input=document.getElementById("searchInput").value.toLowerCase();
let table=document.getElementById("projectTable");
let tr=table.getElementsByTagName("tr");

for(let i=1;i<tr.length;i++){

let td=tr[i].getElementsByTagName("td");

if(td.length>0){	

let text=tr[i].textContent.toLowerCase();

if(text.indexOf(input)>-1){
tr[i].style.display="";
}else{
tr[i].style.display="none";
}

}

}

}
</script>

</head>

<body class="bg-gray-100">

<div class="flex min-h-screen">

<!-- Sidebar -->
<div class="w-64 min-w-[250px] bg-white shadow-lg flex-shrink-0">

<div class="p-5 font-bold text-xl border-b">
HOMES
</div>

<nav class="p-4 space-y-2 text-gray-600">

<a href="dashboard" class="block p-3 rounded-lg hover:bg-blue-100">Dashboard</a>
<a href="presentation" class="block p-3 rounded-lg hover:bg-blue-100">Presentation</a>
<a href="quotation" class="block p-3 rounded-lg hover:bg-blue-100">Quotation</a>
<a href="measurement" class="block p-3 rounded-lg hover:bg-blue-100">Measurement</a>
<a href="purchase" class="block p-3 rounded-lg hover:bg-blue-100">Purchase</a>
<a href="dispatch" class="block p-3 rounded-lg hover:bg-blue-100">Dispatch</a>
<a href="payment" class="block p-3 rounded-lg hover:bg-blue-100">Payment</a>
<a href="installation" class="block p-3 rounded-lg hover:bg-blue-100">Installation</a>

<a href="login" class="block p-3 rounded-lg text-red-500 hover:bg-red-100">
Logout
</a>

</nav>

</div>

<!-- Main -->
<div class="flex-1 overflow-x-auto bg-gray-100">

<div class="p-4 md:p-6 w-full">

<h1 class="text-2xl md:text-3xl font-bold mb-6">
Dashboard
</h1>
<!-- Cards -->
<div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 mb-8">

<div class="bg-white p-5 rounded-xl shadow">
<h2 class="text-gray-500">Projects</h2>

<p class="text-2xl font-bold">
<%= (request.getAttribute("projects")!=null)?
((List)request.getAttribute("projects")).size():0 %>
</p>

</div>

</div>

<!-- Table Section -->
<div class="bg-white p-4 md:p-6 rounded-xl shadow w-full overflow-hidden">

<div class="flex flex-col md:flex-row justify-between items-start md:items-center gap-3 mb-4">

<h2 class="text-lg md:text-xl font-semibold">
Total Projects
</h2>

<div class="flex flex-col sm:flex-row gap-2 w-full md:w-auto">

<input type="text"
id="searchInput"
onkeyup="searchProject()"
placeholder="Search Projects..."
class="border px-3 py-2 rounded-lg w-full sm:w-64">

<a href="addproject"
class="bg-blue-500 text-white px-4 py-2 rounded-lg text-center whitespace-nowrap">
Add Project
</a>

</div>

</div>

<!-- TABLE FIX -->
<div class="w-full overflow-x-auto">

<table id="projectTable" class="min-w-[1000px] w-full border-collapse text-sm md:text-base">

<thead>

<tr class="bg-gray-200 text-left">

<th class="p-3 whitespace-nowrap">Project Name</th>
<th class="p-3 whitespace-nowrap">Manager</th>
<th class="p-3 whitespace-nowrap">Client</th>
<th class="p-3 whitespace-nowrap">ArchitectName</th>
<th class="p-3 whitespace-nowrap">InstallerName</th>
<th class="p-3 whitespace-nowrap">Start Date</th>
<th class="p-3 whitespace-nowrap">End Date</th>

<th class="p-3 whitespace-nowrap">Status</th>
<th class="p-3 whitespace-nowrap">InstallationStatus</th>
<th class="p-3 whitespace-nowrap">Actions</th>

</tr>

</thead>

<tbody>

<%

List<Project> projects=(List<Project>)request.getAttribute("projects");

if(projects!=null && !projects.isEmpty()){

for(Project p:projects){

%>

<tr class="border-b hover:bg-gray-50">

<td class="p-3 whitespace-nowrap"><%=p.getProjectName()%></td>
<td class="p-3 whitespace-nowrap"><%=p.getManager()%></td>
<td class="p-3 whitespace-nowrap"><%=p.getClient()%></td>
<td class="p-3 whitespace-nowrap"><%=p.getArchitectName()%></td>
<td class="p-3 whitespace-nowrap"><%=p.getInstallerName()%></td>
<td class="p-3 whitespace-nowrap"><%=p.getStartDate()%></td>
<td class="p-3 whitespace-nowrap"><%=p.getEndDate()%></td>
<td class="p-3 text-green-600 whitespace-nowrap"><%=p.getStatus()%></td>
<td class="p-3 text-green-600 whitespace-nowrap"><%=p.getInstallationStatus()%></td>

<td class="p-3 whitespace-nowrap space-x-2">

<a href="editproject?id=<%=p.getId()%>"
class="bg-green-500 text-white px-2 py-1 rounded text-xs md:text-sm">
Edit
</a>

<a href="deleteproject?id=<%=p.getId()%>"
class="bg-red-500 text-white px-2 py-1 rounded text-xs md:text-sm"
onclick="return confirm('Delete this project?')">
Delete
</a>

</td>

</tr>

<%

}

}else{

%>

<tr>

<td colspan="10" class="text-center p-4 text-gray-500">
No Projects Added Yet
</td>

</tr>

<%

}

%>

</tbody>

</table>

</div>

</div>

</div>

</div>

</div>

</body>
</html>