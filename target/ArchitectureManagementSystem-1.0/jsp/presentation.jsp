<%@ page import="java.util.List" %>
<%@ page import="com.ams.model.Project" %>
<%@ page import="com.ams.model.Presentation" %>

<%
List<Project> projects = (List<Project>)request.getAttribute("projects");
Project project = (Project)request.getAttribute("project");
List<Presentation> files = (List<Presentation>)request.getAttribute("files");
Integer selectedProjectId = (Integer)request.getAttribute("selectedProjectId");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Presentation</title>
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

<a href="dashboard" class="block p-3 rounded-lg hover:bg-blue-100">
Dashboard
</a>

<a href="presentation" class="block p-3 rounded-lg bg-blue-500 text-white">
Presentation
</a>

<a href="quotation" class="block p-3 rounded-lg hover:bg-blue-100">Quotation</a>
<a href="measurement" class="block p-3 rounded-lg hover:bg-blue-100">Measurement</a>
<a href="purchase" class="block p-3 rounded-lg hover:bg-blue-100">Purchase</a>
<a href="dispatch" class="block p-3 rounded-lg hover:bg-blue-100">Dispatch</a>
<a href="payment" class="block p-3 rounded-lg hover:bg-blue-100">Payment</a>
<a href="installation" class="block p-3 rounded-lg hover:bg-blue-100">Installation</a>

<a href="login"
class="block p-3 rounded-lg text-red-500 hover:bg-red-100">
Logout
</a>

</nav>

</div>


<!-- Main Content -->
<div class="flex-1 p-6">

<h1 class="text-xl font-semibold mb-6">
Presentation
</h1>


<!-- Select Project -->
<div class="bg-white p-4 rounded-lg shadow mb-6">

<label class="font-medium">Select Project:</label>

<form method="get" action="presentation">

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
<input type="text"
value="<%=project!=null?project.getProjectName():""%>"
class="w-full border p-2 rounded-lg">
</div>

<div>
<label class="text-sm">Assigned To</label>
<input type="text"
value="<%=project!=null?project.getManager():""%>"
class="w-full border p-2 rounded-lg">
</div>

<div>
<label class="text-sm">Client Name</label>
<input type="text"
value="<%=project!=null?project.getClient():""%>"
class="w-full border p-2 rounded-lg">
</div>

<div>
<label class="text-sm">Start Date</label>
<input type="date"
value="<%=project!=null?project.getStartDate():""%>"
class="w-full border p-2 rounded-lg">
</div>

<div>
<label class="text-sm">End Date</label>
<input type="date"
value="<%=project!=null?project.getEndDate():""%>"
class="w-full border p-2 rounded-lg">
</div>

</div>
</div>


<!-- Presentation Upload -->
<div class="bg-white p-5 rounded-lg shadow">

<h2 class="font-semibold mb-4">
Presentation Uploading
</h2>

<form action="uploadPresentation"
method="post"
enctype="multipart/form-data"
class="flex gap-3 mb-4">

<input type="hidden"
name="projectId"
value="<%=selectedProjectId%>">

<input type="file"
name="file"
class="border p-2 rounded-lg w-full"
required>

<button class="bg-blue-600 text-white px-5 py-2 rounded-lg">
Upload
</button>

</form>

<div class="bg-white p-5 rounded-lg shadow">

<h2 class="font-semibold mb-4">Uploaded Files</h2>

<table class="w-full border">

<tr class="bg-gray-200">


<th class="p-3 text-left">No</th>
<th class="p-3 text-left">File Name</th>
<th class="p-3 text-left">Upload Date</th>
<th class="p-2">View</th>
<th class="p-2">Download</th>
<th class="p-2">Delete</th>


<tbody class="text-gray-600">

<%
if(files != null && !files.isEmpty()){

    int count = 1;

    for(Presentation f : files){
%>

<tr class="border-t hover:bg-gray-50 transition">

<td class="p-3"><%=count++%></td>

<td class="p-3 font-medium text-gray-800 break-all">
    <%=f.getFileName()%>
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
<a href="deletePresentation?id=<%=f.getId()%>&projectId=<%=selectedProjectId%>"
onclick="return confirm('Delete this file?')"
class="bg-red-600 text-white px-3 py-1 rounded">
Delete
</a>
</td>

</td>

</tr>

<%
    }

}else{
%>

<tr>
<td colspan="4" class="text-center p-5 text-gray-400">
No Presentation Uploaded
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