<%@ page import="java.util.List" %>
<%@ page import="com.ams.model.Project" %>

<%
if(session.getAttribute("admin")==null){
    response.sendRedirect("admin-login.jsp");
    return;
}

String adminName = (session.getAttribute("adminName") != null) 
    ? session.getAttribute("adminName").toString()
    : session.getAttribute("admin").toString();

List<Project> projects = (List<Project>)request.getAttribute("projects");

// COUNTS
int total = 0;
int inProgress = 0;
int pending = 0;
int completed = 0;

if(projects != null){
    total = projects.size();

    for(Project p : projects){
        if(p.getStatus()!=null){

            if(p.getStatus().equalsIgnoreCase("Project Started")){
                inProgress++;
            } 
            else if(p.getStatus().equalsIgnoreCase("Pending")){
                pending++;
            } 
            else if(p.getStatus().equalsIgnoreCase("Completed")){
                completed++;
            }

        }
    }
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100">

<%@ include file="includes/sidebar.jsp" %>
<%@ include file="includes/header.jsp" %>

<div class="ml-64 p-10">

<div class="flex justify-between items-center mb-6">
    <h1 class="text-3xl font-bold">Dashboard</h1>
    
</div>

<!-- ✅ CARDS -->
<div class="grid grid-cols-4 gap-6 mb-10">

<div class="bg-white p-6 rounded shadow">
<h2>Total</h2>
<p class="text-3xl text-indigo-600"><%= total %></p>
</div>

<div class="bg-white p-6 rounded shadow">
<h2>In Progress</h2>
<p class="text-3xl text-blue-600"><%= inProgress %></p>
</div>

<div class="bg-white p-6 rounded shadow">
<h2>Pending</h2>
<p class="text-3xl text-red-600"><%= pending %></p>
</div>

<div class="bg-white p-6 rounded shadow">
<h2>Completed</h2>
<p class="text-3xl text-green-600"><%= completed %></p>
</div>

</div>

<!-- TABLE -->
<div class="bg-white rounded shadow overflow-hidden">

<table class="w-full text-left">

<thead class="bg-gray-200">
<tr>
<th class="p-3">Project Name</th>
<th class="p-3">Manager</th>
<th class="p-3">Client</th>
<th class="p-3">Architect</th>
<th class="p-3">Start Date</th>
<th class="p-3">End Date</th>
<th class="p-3">Status</th>
<th class="p-3">Action</th>
</tr>
</thead>

<tbody>

<%
if(projects != null && !projects.isEmpty()){
for(Project p : projects){
%>

<tr class="border-t hover:bg-gray-50">

<td class="p-3"><%=p.getProjectName()%></td>
<td class="p-3"><%=p.getManager()%></td>
<td class="p-3"><%=p.getClient()%></td>
<td class="p-3"><%=p.getArchitectName()%></td>
<td class="p-3"><%=p.getStartDate()%></td>
<td class="p-3"><%=p.getEndDate()%></td>

<td class="p-3 font-semibold 
<%= p.getStatus().equalsIgnoreCase("Completed") ? "text-green-600" :
    p.getStatus().equalsIgnoreCase("Pending") ? "text-red-600" :
    "text-blue-600" %>">

<%=p.getStatus()%>

</td>

<td class="p-3">

<a href="${pageContext.request.contextPath}/execute-delete-project?id=<%=p.getId()%>&from=admin"
class="bg-red-500 text-white px-3 py-1 rounded"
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
<td colspan="8" class="text-center p-4 text-gray-500">
No Projects Found
</td>
</tr>

<%
}
%>

</tbody>

</table>

</div>

</div>

</body>
</html>