<%@ page import="java.util.List" %>
<%@ page import="com.ams.model.Project" %>
<%@ page import="com.ams.model.Measurement" %>

<%
List<Project> projects = (List<Project>)request.getAttribute("projects");
Project project = (Project)request.getAttribute("project");
List<Measurement> files = (List<Measurement>)request.getAttribute("files");
Integer selectedProjectId = (Integer)request.getAttribute("selectedProjectId");
%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Measurement</title>

<script src="https://cdn.tailwindcss.com"></script>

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
<a href="measurement" class="block p-3 rounded-lg bg-blue-500 text-white">Measurement</a>
<a href="purchase" class="block p-3 rounded-lg hover:bg-blue-100">Purchase</a>
<a href="dispatch" class="block p-3 rounded-lg hover:bg-blue-100">Dispatch</a>
<a href="payment" class="block p-3 rounded-lg hover:bg-blue-100">Payment</a>
<a href="installation" class="block p-3 rounded-lg hover:bg-blue-100">Installation</a>

<a href="login" class="block p-3 rounded-lg text-red-500 hover:bg-red-100">Logout</a>

</nav>

</div>


<!-- Main Content -->
<div class="flex-1 p-6">

<h1 class="text-xl font-semibold mb-6">Measurement</h1>


<!-- Select Project -->
<div class="bg-white p-4 rounded-lg shadow mb-6">

<label class="font-medium">Select Project:</label>

<form method="get" action="measurement">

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


<!-- General Details -->
<div class="bg-white p-5 rounded-lg shadow mb-6">

<h2 class="font-semibold mb-4">General Details</h2>

<div class="grid grid-cols-2 gap-4">

<div>
<label class="text-sm">Project Name</label>
<input type="text" value="<%=project!=null?project.getProjectName():""%>" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">Assigned To</label>
<input type="text" value="<%=project!=null?project.getManager():""%>" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">Client Name</label>
<input type="text" value="<%=project!=null?project.getClient():""%>" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">Start Date</label>
<input type="date" value="<%=project!=null?project.getStartDate():""%>" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">End Date</label>
<input type="date" value="<%=project!=null?project.getEndDate():""%>" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">Status</label>
<input type="text" value="<%=project!=null?project.getStatus():""%>" class="w-full border p-2 rounded-lg" readonly>
</div>

</div>

</div>


<!-- Architect Details -->
<div class="bg-white p-5 rounded-lg shadow mb-6">

<h2 class="font-semibold mb-4">Architect Details</h2>

<div class="grid grid-cols-2 gap-4">

<div>
<label class="text-sm">Architect Name</label>
<input type="text" value="<%=project!=null?project.getArchitectName():""%>" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">Company Name</label>
<input type="text" value="<%=project!=null?project.getCompanyName():""%>" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">Architect Phone</label>
<input type="text" value="<%=project!=null?project.getArchitectPhone():""%>" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">Architect Email</label>
<input type="email" value="<%=project!=null?project.getArchitectEmail():""%>" class="w-full border p-2 rounded-lg" readonly>
</div>

</div>

</div>


<!-- Measurement Upload Section -->
<div class="bg-white p-5 rounded-lg shadow mb-6">

<h2 class="font-semibold mb-6">Measurement Uploading</h2>

<form action="uploadMeasurement" method="post" enctype="multipart/form-data">

<input type="hidden" name="projectId" value="<%=selectedProjectId%>">

<div class="grid grid-cols-3 gap-6">

<div class="border-2 border-dashed border-blue-400 p-6 text-center rounded-lg">

<p class="text-gray-500 mb-4">Upload PDF or DWG files</p>
<input type="file" name="files" multiple class="mb-4">

</div>

<div class="border-2 border-dashed border-blue-400 p-6 text-center rounded-lg">

<p class="text-gray-500 mb-4">Upload Site Images</p>
<input type="file" name="files" multiple class="mb-4">

</div>

<div class="border-2 border-dashed border-blue-400 p-6 text-center rounded-lg">

<p class="text-gray-500 mb-4">Upload Site Video</p>
<input type="file" name="files" multiple class="mb-4">

</div>

</div>

<button class="mt-6 bg-blue-500 text-white px-6 py-2 rounded-lg">
Submit All Files
</button>

</form>

</div>


<!-- Uploaded Files Table -->
<div class="bg-white p-5 rounded-lg shadow">

<h2 class="font-semibold mb-4">Uploaded Files</h2>

<table class="w-full border">

<tr class="bg-gray-200">
<th class="p-3 text-left">No</th>
<th class="p-2">File Name</th>
<th class="p-2">Upload Date</th>
<th class="p-2">View</th>
<th class="p-2">Download</th>
<th class="p-2">Delete</th>
</tr>

<%
if(files != null && !files.isEmpty()){

    int count = 1;

    for(Measurement f : files){
%>

<tr class="border">

<td class="p-2"><%=count++%></td>

<td class="p-2"><%=f.getFileName()%></td>

<td class="p-2">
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
<a href="deleteMeasurement?id=<%=f.getId()%>&projectId=<%=selectedProjectId%>"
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
<td colspan="5" class="text-center p-4 text-gray-500">
No files uploaded
</td>
</tr>

<%
}
%>

</table>

</div>

</div>

</div>

</body>
</html>