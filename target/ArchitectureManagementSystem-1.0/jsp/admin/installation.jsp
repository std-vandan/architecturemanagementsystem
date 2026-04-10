<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin - Installation Management</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100">

<%@ include file="includes/sidebar.jsp" %>
<%@ include file="includes/header.jsp" %>

<div class="ml-64 p-8">

<h2 class="text-3xl font-bold mb-6">Installation Management (Admin)</h2>

<div class="bg-white shadow-lg rounded-lg p-6">

<!-- SEARCH -->
<div class="flex justify-between mb-4">
<h3 class="text-xl font-semibold">All Installation Records</h3>

<input id="searchInput" type="text" placeholder="Search..."
class="border px-3 py-2 rounded-md focus:ring-2 focus:ring-purple-500">
</div>

<!-- TABLE -->
<div class="overflow-x-auto">
<table class="min-w-full border text-sm">

<thead class="bg-purple-600 text-white">
<tr>
<th class="px-4 py-2">ID</th>
<th class="px-4 py-2">Project</th>
<th class="px-4 py-2">Client</th>
<th class="px-4 py-2">Start</th>
<th class="px-4 py-2">End</th>
<th class="px-4 py-2">Status</th>
<th class="px-4 py-2">Installer</th>
<th class="px-4 py-2">Company</th>
<th class="px-4 py-2">Upload Date</th>
<th class="px-4 py-2">File</th>
<th class="px-4 py-2">Action</th>
</tr>
</thead>

<tbody id="tableBody" class="text-center">

<c:forEach var="p" items="${projects}" varStatus="loop">

<tr class="border-b hover:bg-gray-50 align-middle">

<!-- ID -->
<td class="px-4 py-2 whitespace-nowrap">${loop.index + 1}</td>

<!-- BASIC -->
<td class="px-4 py-2 whitespace-nowrap">${p.projectName}</td>
<td class="px-4 py-2 whitespace-nowrap">${p.client}</td>
<td class="px-4 py-2 whitespace-nowrap">${p.installationStartDate}</td>
<td class="px-4 py-2 whitespace-nowrap">${p.installationEndDate}</td>

<!-- STATUS -->
<td class="px-4 py-2 whitespace-nowrap">
<span class="px-3 py-1 rounded-full text-xs
${p.installationStatus == 'Completed' ? 'bg-green-100 text-green-700' : 'bg-yellow-100 text-yellow-700'}">
${p.installationStatus}
</span>
</td>

<td class="px-4 py-2 whitespace-nowrap">${p.installerName}</td>
<td class="px-4 py-2 whitespace-nowrap">${p.installerCompany}</td>

<!-- UPLOAD DATE -->
<td class="px-4 py-2 whitespace-nowrap">
<c:if test="${not empty p.files}">
${p.files[0].uploadDate}
</c:if>
<c:if test="${empty p.files}">-</c:if>
</td>

<!-- FILE -->
<td class="px-4 py-2 max-w-[200px] truncate">
<c:if test="${not empty p.files}">
<a href="<%=request.getContextPath()%>/uploads/${p.files[0].fileName}"
target="_blank"
class="text-indigo-600 hover:underline">
${p.files[0].fileName}
</a>
</c:if>

<c:if test="${empty p.files}">
<span class="text-gray-400">No File</span>
</c:if>
</td>

<!-- ACTION -->
<td class="px-4 py-2 whitespace-nowrap">
<c:if test="${not empty p.files}">

<div class="flex justify-center gap-2">

<a href="<%=request.getContextPath()%>/uploads/${p.files[0].fileName}"
download
class="bg-green-500 hover:bg-green-600 text-white px-3 py-1 rounded text-xs">
Download
</a>

<a href="<%=request.getContextPath()%>/admin/deleteInstallation?id=${p.files[0].id}&projectId=${p.id}"
onclick="return confirm('Delete this file?')"
class="bg-red-500 hover:bg-red-600 text-white px-3 py-1 rounded text-sm">
Delete
</a>

</div>

</c:if>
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
document.querySelectorAll("#tableBody tr").forEach(row=>{
row.style.display = row.innerText.toLowerCase().includes(value) ? "" : "none";
});
});
</script>

</body>
</html>