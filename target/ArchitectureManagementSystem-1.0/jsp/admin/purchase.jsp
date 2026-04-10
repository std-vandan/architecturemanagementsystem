<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Purchase Management</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100">

<%@ include file="includes/sidebar.jsp" %>
<%@ include file="includes/header.jsp" %>

<div class="ml-64 p-8">

<h2 class="text-3xl font-bold mb-6">Purchase Management</h2>

<div class="bg-white shadow-lg rounded-lg p-6">

<div class="flex justify-between items-center mb-6">
<h3 class="text-xl font-semibold">Purchase</h3>

<input type="text" id="searchInput" placeholder="Search..."
class="border px-4 py-2 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-400">
</div>

<div class="overflow-x-auto">

<table class="min-w-full border border-gray-200 table-fixed">

<thead class="bg-purple-600 text-white">
<tr class="text-sm">
<th class="py-3 px-4 text-center align-middle">ID</th>
<th class="py-3 px-4 text-center align-middle">Project Name</th>
<th class="py-3 px-4 text-center align-middle">Client Name</th>
<th class="py-3 px-4 text-center align-middle">Phone</th>
<th class="py-3 px-4 text-center align-middle">Assigned To</th>
<th class="py-3 px-4 text-center align-middle">Start Date</th>
<th class="py-3 px-4 text-center align-middle">End Date</th>
<th class="py-3 px-4 text-center align-middle">Upload Date</th>
<th class="py-3 px-4 text-center align-middle">File</th>
<th class="py-3 px-4 text-center align-middle">Download</th>
<th class="py-3 px-4 text-center align-middle">Delete</th>
</tr>
</thead>

<tbody id="purchaseTable" class="text-gray-700">

<c:set var="count" value="1"/>

<c:forEach var="p" items="${purchases}">

<tr class="border-b hover:bg-gray-50 text-center align-middle">

<td class="py-4 px-4 align-middle">${count}</td>
<c:set var="count" value="${count+1}"/>

<td class="py-4 px-4 align-middle">${p.projectName}</td>
<td class="py-4 px-4 align-middle">${p.client}</td>
<td class="py-4 px-4 align-middle">${p.architectPhone}</td>
<td class="py-4 px-4 align-middle">${p.assignedTo}</td>
<td class="py-4 px-4 align-middle whitespace-nowrap">${p.startDate}</td>
<td class="py-4 px-4 align-middle whitespace-nowrap">${p.endDate}</td>

<td class="py-4 px-4 align-middle whitespace-nowrap text-gray-600">
${p.uploadDate}
</td>

<!-- FILE -->
<td class="py-4 px-4 align-middle break-words max-w-[220px]">
<a href="<%=request.getContextPath()%>/uploads/${p.fileName}"
class="text-indigo-600 hover:underline">
${p.fileName}
</a>
</td>

<!-- DOWNLOAD -->
<td class="py-4 px-4 align-middle">
<a href="<%=request.getContextPath()%>/uploads/${p.fileName}"
download
class="bg-green-500 hover:bg-green-600 text-white px-3 py-1 rounded text-sm">
Download
</a>
</td>

<!-- DELETE -->
<td class="py-4 px-4 align-middle">
<a href="admin/deletePurchase?id=${p.id}&fileName=${p.fileName}"
onclick="return confirm('Delete this file?')"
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
document.getElementById("searchInput").addEventListener("keyup", function(){
    let value = this.value.toLowerCase();
    let rows = document.querySelectorAll("#purchaseTable tr");

    rows.forEach(row => {
        let project = row.cells[1]?.innerText.toLowerCase();
        row.style.display = project.includes(value) ? "" : "none";
    });
});
</script>

</body>
</html>