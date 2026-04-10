<%@ page import="java.util.List" %>
<%@ page import="com.ams.model.Project" %>
<%@ page import="com.ams.model.Installation" %>

<%
List<Project> projects = (List<Project>)request.getAttribute("projects");
Project project = (Project)request.getAttribute("project");
Installation installation = (Installation)request.getAttribute("installation");

List<Installation> files = (List<Installation>)request.getAttribute("files");

Integer selectedProjectId = (Integer)request.getAttribute("selectedProjectId");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Installation</title>

<script src="https://cdn.tailwindcss.com"></script>

<style>
.btn-hover:hover{
transform:scale(1.05);
transition:0.2s;
}
</style>

</head>

<body class="bg-gray-100">

<div class="flex">

<!-- Sidebar -->
<div class="w-64 h-screen bg-white shadow-lg">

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

<a href="installation" class="block p-3 rounded-lg bg-blue-500 text-white">
Installation
</a>

<a href="login" class="block p-3 rounded-lg text-red-500 hover:bg-red-100">Logout</a>

</nav>
</div>


<!-- MAIN CONTENT -->
<div class="flex-1 p-6">

<h1 class="text-xl font-semibold mb-6">Installation</h1>


<!-- PROJECT SELECT -->
<div class="bg-white p-4 rounded-lg shadow mb-6">

<label class="font-medium">Select Project:</label>

<form method="get" action="installation">

<select name="projectId"
onchange="this.form.submit()"
class="w-full mt-2 border p-2 rounded-lg">

<option value="">Select Project</option>

<%
if(projects!=null){
for(Project p : projects){
%>

<option value="<%=p.getId()%>"
<%= (selectedProjectId!=null && p.getId()==selectedProjectId) ? "selected" : "" %>>

<%=p.getProjectName()%>

</option>

<%
}
}
%>

</select>

</form>

</div>


<form action="saveInstallation" method="post" enctype="multipart/form-data">

<input type="hidden" name="projectId" value="<%=selectedProjectId%>">


<!-- INSTALLATION DETAILS -->
<div class="bg-white p-6 rounded-lg shadow mb-6">

<h2 class="font-semibold mb-4">Installation Details</h2>

<div class="grid grid-cols-2 gap-4">

<div>
<label class="text-sm">Project Name</label>
<input type="text"
value="<%= project!=null ? project.getProjectName() : "" %>"
class="w-full border p-2 rounded-lg"
readonly>
</div>

<div>
<label class="text-sm">Client Name</label>
<input type="text"
value="<%= project!=null ? project.getClient() : "" %>"
class="w-full border p-2 rounded-lg"
readonly>
</div>

<div>
<label class="text-sm">Installation Start Date</label>
<input type="date" name="startDate" value="<%=project!=null?project.getStartDate():""%>" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">Installation End Date</label>
<input type="date" name ="endDate" value="<%=project!=null?project.getEndDate():""%>" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">Status</label>

<select name="projectStatus" class="w-full border p-2 rounded-lg">

<option <%=project!=null && "Pending".equals(project.getStatus())?"selected":""%>>Pending</option>

<option <%=project!=null && "In Progress".equals(project.getStatus())?"selected":""%>>In Progress</option>

<option <%=project!=null && "Completed".equals(project.getStatus())?"selected":""%>>Completed</option>

</select>

</div>



</div>

</div>



<!-- INSTALLER DETAILS -->
<div class="bg-white p-5 rounded-lg shadow mb-6">

<h2 class="font-semibold mb-4">Installer Details</h2>

<div class="grid grid-cols-2 gap-4">

<div>
<label class="text-sm">Installer Name</label>
<input type="text"
value="<%=project!=null?project.getInstallerName():""%>"
class="w-full border p-2 rounded-lg"
readonly>
</div>

<div>
<label class="text-sm">Company Name</label>
<input type="text"
value="<%=project!=null?project.getInstallerCompany():""%>"
class="w-full border p-2 rounded-lg"
readonly>
</div>

<div>
<label class="text-sm">Phone</label>
<input type="text"
value="<%=project!=null?project.getInstallerPhone():""%>"
class="w-full border p-2 rounded-lg"
readonly>
</div>

<div>
<label class="text-sm">Email</label>
<input type="email"
value="<%=project!=null?project.getInstallerEmail():""%>"
class="w-full border p-2 rounded-lg"
readonly>
</div>




</div>

</div>

<div class="bg-white p-5 rounded-lg shadow mb-6">

<h2 class="font-semibold mb-4">Installation Status</h2>

<div class="grid grid-cols-2 gap-4">

<div>
<label class="text-sm">Installation Status</label>

<select name="installationStatus" class="w-full border p-2 rounded-lg">

<option <%=project!=null && "Pending".equals(project.getInstallationStatus())?"selected":""%>>Pending</option>

<option <%=project!=null && "In Progress".equals(project.getInstallationStatus())?"selected":""%>>In Progress</option>

<option <%=project!=null && "Completed".equals(project.getInstallationStatus())?"selected":""%>>Completed</option>

</select>

</div>

</div>

</div>



<!-- INSTALLATION UPLOAD -->
<div class="bg-white p-6 rounded-lg shadow mb-6">

<h2 class="font-semibold mb-6">Installation Upload</h2>

<div class="grid grid-cols-3 gap-4">

<div class="border-2 border-dashed border-blue-400 p-6 text-center rounded-lg">

<p class="text-gray-500 mb-3">Upload Site Images</p>

<input type="file" name="files" multiple class="mb-3">

</div>


<div class="border-2 border-dashed border-blue-400 p-6 text-center rounded-lg">

<p class="text-gray-500 mb-3">Upload Completion Photos</p>

<input type="file" name="files" multiple class="mb-3">

</div>


<div class="border-2 border-dashed border-blue-400 p-6 text-center rounded-lg">

<p class="text-gray-500 mb-3">Upload Client Approval</p>

<input type="file" name="files" multiple class="mb-3">

</div>

</div>



<!-- NOTES -->
<div class="mt-6">

<label class="text-sm">Installation Notes</label>

<textarea name="notes"
class="w-full border p-2 rounded-lg mt-2"
rows="4"></textarea>

</div>



<button class="mt-6 bg-blue-500 text-white px-6 py-2 rounded-lg shadow hover:bg-blue-600 btn-hover">

Submit Installation

</button>

</div>

</form>



<!-- FILE TABLE -->

<div class="bg-white p-6 rounded-2xl shadow-lg">

<h2 class="text-lg font-semibold mb-4 text-gray-700">Installation Files</h2>

<div class="overflow-x-auto">

<table class="w-full border border-gray-200 rounded-lg overflow-hidden">

<thead class="bg-gray-100 text-gray-700">
<tr>
<th class="p-3 text-left">No</th>
<th class="p-3 text-left">File Name</th>
<th class="p-3 text-left">Notes</th>
<th class="p-3 text-left">Upload Date</th>
<th class="p-3 text-center">View</th>
<th class="p-3 text-center">Download</th>
<th class="p-3 text-center">Delete</th>
</tr>
</thead>

<tbody class="text-gray-600">

<%
if(files != null && !files.isEmpty()){

    int count = 1;

    for(Installation f : files){
%>

<tr class="border-t hover:bg-gray-50 transition">

<td class="p-3"><%=count++%></td>

<td class="p-3 font-medium text-gray-800 break-all">
    <%=f.getFileName()%>
</td>

<td class="p-3">
    <%=f.getNotes() != null ? f.getNotes() : "-"%>
</td>

<td class="p-3">
    <%=f.getUploadDate()%>
</td>

<td class="p-2">
<a href="<%=request.getContextPath()%>/uploads/<%=f.getFileName()%>"
target="_blank"
class="bg-blue-600 text-white px-3 py-1 rounded">
View
</a>
</td>

<td class="p-2">
<a href="uploads/<%=f.getFileName()%>" download
class="bg-gray-800 text-white px-3 py-1 rounded">
Download
</a>
</td>

<td class="p-2">
<a href="deleteInstallation?id=<%=f.getId()%>&projectId=<%=selectedProjectId%>"
onclick="return confirm('Delete this file?')"
class="bg-red-600 text-white px-3 py-1 rounded">
Delete
</a>
</td>

</tr>

<%
    }

}else{
%>

<tr>
<td colspan="6" class="text-center p-5 text-gray-400">
No installation records available for this project.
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

</body>
</html>