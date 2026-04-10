<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin - Dispatch Management</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100">

<%@ include file="includes/sidebar.jsp" %>
<%@ include file="includes/header.jsp" %>

<div class="ml-64 p-8">

<h2 class="text-3xl font-bold mb-6">Dispatch Management (Admin)</h2>

<div class="bg-white shadow-lg rounded-lg p-6">

<!-- Top Bar -->
<div class="flex justify-between items-center mb-4">
<h3 class="text-xl font-semibold">All Dispatch Records</h3>

<input type="text" id="searchInput" placeholder="Search dispatch..."
class="border px-3 py-2 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
</div>

<!-- Table -->
<div class="overflow-x-auto">

<table class="min-w-full border border-gray-200 table-fixed">

<thead class="bg-purple-600 text-white">
<tr>
<th class="px-4 py-2 whitespace-nowrap">ID</th>
<th class="px-4 py-2 whitespace-nowrap">Project</th>
<th class="px-4 py-2 whitespace-nowrap">Client</th>
<th class="px-4 py-2 whitespace-nowrap">Phone</th>
<th class="px-4 py-2 whitespace-nowrap">Assigned To</th>
<th class="px-4 py-2 whitespace-nowrap">Start Date</th>
<th class="px-4 py-2 whitespace-nowrap">End Date</th>
<th class="px-4 py-2 whitespace-nowrap">Freight</th>
<th class="px-4 py-2 whitespace-nowrap">Files</th>
<th class="px-4 py-2 whitespace-nowrap">Action</th>
</tr>
</thead>

<tbody id="dispatchTable" class="text-center bg-gray-50">

<c:set var="count" value="1"/>

<c:forEach var="d" items="${dispatchList}">

<tr class="border-b hover:bg-gray-100 transition">

<td class="px-4 py-2 whitespace-nowrap">${count}</td>
<c:set var="count" value="${count+1}"/>

<td class="px-4 py-2 whitespace-nowrap">${d.projectName}</td>
<td class="px-4 py-2 whitespace-nowrap">${d.client}</td>
<td class="px-4 py-2 whitespace-nowrap">${d.architectPhone}</td>
<td class="px-4 py-2 whitespace-nowrap">${d.assignedTo}</td>
<td class="px-4 py-2 whitespace-nowrap">${d.startDate}</td>
<td class="px-4 py-2 whitespace-nowrap">${d.endDate}</td>
<td class="px-4 py-2 whitespace-nowrap">₹ ${d.freight}</td>

<!-- FILE -->
<td class="px-4 py-2 max-w-[250px] truncate">
<a href="<%=request.getContextPath()%>/uploads/${d.fileName}"
target="_blank"
title="${d.fileName}"
class="text-indigo-600 hover:underline">
${d.fileName}
</a>
</td>

<!-- ACTION -->
<td class="px-4 py-2 whitespace-nowrap space-x-2">

<a href="<%=request.getContextPath()%>/uploads/${d.fileName}" download
class="bg-green-500 hover:bg-green-600 text-white px-3 py-1 rounded text-sm">
Download
</a>

<a href="<%=request.getContextPath()%>/admin/deleteDispatch?id=${d.id}"
onclick="return confirm('Delete this dispatch?')"
class="bg-red-500 hover:bg-red-600 text-white px-3 py-1 rounded text-sm">
Delete
</a>

</td>

</tr>

</c:forEach>

</tbody>

</table>

</div>

</div>

</div>

<!-- SEARCH -->
<script>
document.addEventListener("DOMContentLoaded", function(){

    const input = document.getElementById("searchInput");

    input.addEventListener("keyup", function(){

        let value = this.value.toLowerCase();
        let rows = document.querySelectorAll("#dispatchTable tr");

        rows.forEach(row => {

            let id = row.cells[0]?.innerText.toLowerCase();
            let project = row.cells[1]?.innerText.toLowerCase();
            let date = row.cells[5]?.innerText.toLowerCase();

            row.style.display =
                id.includes(value) || project.includes(value) || date.includes(value)
                ? "" : "none";
        });

    });

});
</script>

<!-- REALTIME AUTO REFRESH -->
<script>
setInterval(() => {
    location.reload();
}, 10000);
</script>

</body>
</html>