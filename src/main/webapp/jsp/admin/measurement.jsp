<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Measurement Management</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100">

<%@ include file="includes/sidebar.jsp" %>
<%@ include file="includes/header.jsp" %>

<div class="ml-64 p-8">

<h2 class="text-3xl font-bold mb-6">Measurement Management (Admin)</h2>

<div class="bg-white shadow-lg rounded-lg p-6">

<div class="flex justify-between mb-4">
<h3 class="text-xl font-semibold">All Measurement Records</h3>

<input type="text" id="searchInput" placeholder="Search measurement..."
class="border px-3 py-2 rounded-md">
</div>

<div class="overflow-x-auto">

<table class="min-w-full text-center">

<thead class="bg-purple-600 text-white">
<tr>
<th>ID</th>
<th>Project</th>
<th>Client</th>
<th>Phone</th>
<th>Architect</th>
<th>Start Date</th>
<th>End Date</th>
<th>Upload Date</th>
<th>PDF</th>
<th>Action</th>
</tr>
</thead>

<tbody id="measurementTable" class="bg-gray-50">

<c:set var="count" value="1"/>

<c:forEach var="m" items="${measurements}">

<tr class="border-b hover:bg-gray-100 transition">

<td class="py-4 px-3">${count}</td>
<c:set var="count" value="${count+1}"/>

<td class="py-4 px-3">${m.projectName}</td>
<td class="py-4 px-3">${m.client}</td>
<td class="py-4 px-3">${m.architectPhone}</td>
<td class="py-4 px-3">${m.architectName}</td>
<td class="py-4 px-3">${m.startDate}</td>
<td class="py-4 px-3">${m.endDate}</td>
<td class="py-4 px-3">${m.uploadDate}</td>

<td class="py-4 px-3">
<a href="<%=request.getContextPath()%>/uploads/${m.fileName}"
target="_blank"
class="text-indigo-600 hover:underline break-all">
${m.fileName}
</a>
</td>

<td class="py-4 px-3 space-x-2">

<a href="<%=request.getContextPath()%>/uploads/${m.fileName}" download
class="bg-green-500 hover:bg-green-600 text-white px-3 py-1 rounded text-sm">
Download
</a>

<a href="<%=request.getContextPath()%>/admin/deleteMeasurement?id=${m.id}"
onclick="return confirm('Delete?')"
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
        let rows = document.querySelectorAll("#measurementTable tr");

        rows.forEach(row => {

            let id = row.cells[0]?.innerText.toLowerCase();
            let project = row.cells[1]?.innerText.toLowerCase();

            row.style.display =
                id.includes(value) || project.includes(value) ? "" : "none";
        });

    });

});
</script>

<!-- REALTIME -->
<script>
setInterval(() => {
    location.reload();
}, 10000);
</script>

</body>
</html>