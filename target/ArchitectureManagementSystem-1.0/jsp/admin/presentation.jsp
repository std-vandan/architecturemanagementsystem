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
<html>
<head>
<meta charset="UTF-8">
<title>Presentation Module</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100">

<!-- ✅ Sidebar -->
<%@ include file="includes/sidebar.jsp" %>

<!-- ✅ Header -->
<%@ include file="includes/header.jsp" %>

<div class="ml-64 p-10">

<h2 class="text-3xl font-bold mb-8 text-gray-800">
Presentation Module
</h2>

<!-- SELECT PROJECT -->
<div class="bg-white shadow rounded-lg p-6 mb-8">

<label class="block font-semibold mb-2">Select Project</label>

<form method="get" action="presentation">

<select name="projectId"
onchange="this.form.submit()"
class="w-full border rounded p-3">

<option>Select Project</option>

<%
if(projects!=null){
for(Project p : projects){
%>

<option value="<%=p.getId()%>"
<%= (selectedProjectId!=null && p.getId()==selectedProjectId)?"selected":"" %>>
<%=p.getProjectName()%>
</option>

<%
}
}
%>

</select>

</form>

</div>

<!-- GENERAL DETAILS -->
<% if(project!=null){ %>

<div class="bg-white shadow rounded-lg p-6 mb-8">

<h3 class="text-xl font-semibold mb-6 text-gray-700">
General Details
</h3>

<div class="grid grid-cols-2 gap-6">

<input value="<%=project.getProjectName()%>" class="border p-3 rounded" readonly>
<input value="<%=project.getManager()%>" class="border p-3 rounded" readonly>

<input value="<%=project.getClient()%>" class="border p-3 rounded" readonly>
<input value="<%=project.getArchitectEmail()%>" class="border p-3 rounded" readonly>

<input value="<%=project.getArchitectPhone()%>" class="border p-3 rounded" readonly>
<input value="<%=project.getStartDate()%>" class="border p-3 rounded" readonly>

<input value="<%=project.getEndDate()%>" class="border p-3 rounded" readonly>

</div>

</div>

<!-- ARCHITECT -->
<div class="bg-white shadow rounded-lg p-6 mb-8">

<h3 class="text-xl font-semibold mb-6 text-gray-700">
Architect Details
</h3>

<div class="grid grid-cols-2 gap-6">

<input value="<%=project.getArchitectName()%>" class="border p-3 rounded" readonly>
<input value="<%=project.getCompanyName()%>" class="border p-3 rounded" readonly>

<input value="<%=project.getArchitectPhone()%>" class="border p-3 rounded" readonly>
<input value="<%=project.getArchitectEmail()%>" class="border p-3 rounded" readonly>

</div>

</div>

<!-- FILES -->
<div class="bg-white shadow rounded-lg p-6 mb-8">

<h3 class="text-xl font-semibold mb-6 text-gray-700">
Presentation Uploading
</h3>

<table class="w-full border">

<thead class="bg-gray-200">
<tr>
<th class="p-3 text-left">Drawing File</th>
<th class="p-3 text-left">Upload Date</th>
<th class="p-3 text-left">Actions</th>
</tr>
</thead>

<tbody>

<%
if(files!=null && !files.isEmpty()){
for(Presentation f : files){
%>

<tr class="border-t">

<td class="p-3 text-indigo-600 font-semibold">
<%=f.getFileName()%>
</td>

<td class="p-3">
<%=f.getUploadDate()%>
</td>

<td class="p-3 space-x-2">

<a href="<%=request.getContextPath()%>/uploads/<%=f.getFileName()%>"
target="_blank"
class="bg-blue-500 text-white px-3 py-1 rounded text-sm">
View
</a>

<a href="<%=request.getContextPath()%>/uploads/<%=f.getFileName()%>" download
class="bg-gray-700 text-white px-3 py-1 rounded text-sm">
Download
</a>

<a href="<%=request.getContextPath()%>/admin/deletePresentation?id=<%=f.getId()%>&projectId=<%=selectedProjectId%>"
class="bg-red-600 text-white px-3 py-1 rounded text-sm"
onclick="return confirm('Delete this file?')">
Delete
</a>

</td>

</tr>

<%
}
}else{
%>

<tr>
<td colspan="3" class="text-center p-4 text-gray-400">
No Presentation Uploaded
</td>
</tr>

<% } %>

</tbody>

</table>

</div>

<% } %>

</div>

</body>
</html>