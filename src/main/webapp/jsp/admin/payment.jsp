<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin - Payment Management</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100">

<%@ include file="includes/sidebar.jsp" %>
<%@ include file="includes/header.jsp" %>

<div class="ml-64 p-8">

<h2 class="text-3xl font-bold mb-6">Payment Management (Admin)</h2>

<div class="bg-white shadow-lg rounded-lg p-6">

<div class="flex justify-between items-center mb-4">
<h3 class="text-xl font-semibold">All Payment Records</h3>

<input type="text" id="searchInput" placeholder="Search payment..."
class="border px-3 py-2 rounded-md focus:ring-2 focus:ring-purple-500">
</div>

<div class="overflow-x-auto">

<table class="min-w-full border border-gray-200 table-fixed">

<thead class="bg-purple-600 text-white">
<tr>
<th class="px-4 py-3">ID</th>
<th class="px-4 py-3">Project</th>
<th class="px-4 py-3">Client</th>
<th class="px-4 py-3">Architect</th>
<th class="px-4 py-3">Start</th>
<th class="px-4 py-3">End</th>
<th class="px-4 py-3">Type</th>
<th class="px-4 py-3">Amount</th>
<th class="px-4 py-3">Date</th>
<th class="px-4 py-3">Proof</th>
<th class="px-4 py-3">Action</th>
</tr>
</thead>

<tbody id="paymentTable" class="text-center bg-gray-50">

<c:set var="count" value="1"/>

<c:forEach var="p" items="${paymentList}">

<tr class="border-b hover:bg-gray-100 transition">

<td class="py-3">${count}</td>
<c:set var="count" value="${count+1}"/>

<td class="py-3">${p.projectName}</td>
<td class="py-3">${p.clientName}</td>
<td class="py-3">${p.architectName}</td>
<td class="py-3">${p.startDate}</td>
<td class="py-3">${p.endDate}</td>
<td class="py-3">${p.paymentType}</td>

<!-- ✅ AMOUNT FIX -->
<td class="py-3 font-semibold text-green-600">
<c:choose>
<c:when test="${p.paymentType.toLowerCase() == 'cash'}">
₹ ${p.amount}
</c:when>
<c:otherwise>
-
</c:otherwise>
</c:choose>
</td>

<td class="py-3">${p.paymentDate}</td>

<!-- FILE -->
<td class="py-3">
<c:if test="${p.paymentType.toLowerCase() != 'cash'}">
<a href="<%=request.getContextPath()%>/uploads/${p.fileName}"
target="_blank"
class="text-indigo-600 hover:underline break-all">
${p.fileName}
</a>
</c:if>
</td>

<!-- ACTION -->
<td class="py-3 space-x-2">

<c:if test="${p.paymentType.toLowerCase() != 'cash'}">
<a href="<%=request.getContextPath()%>/uploads/${p.fileName}" download
class="bg-green-500 hover:bg-green-600 text-white px-3 py-1 rounded text-sm">
Download
</a>
</c:if>

<a href="<%=request.getContextPath()%>/admin/deletePayment?id=${p.id}"
onclick="return confirm('Delete payment?')"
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
    let rows = document.querySelectorAll("#paymentTable tr");

    rows.forEach(row => {

        let id = row.cells[0]?.innerText.toLowerCase();
        let project = row.cells[1]?.innerText.toLowerCase();
        let type = row.cells[6]?.innerText.toLowerCase();

        row.style.display =
            id.includes(value) || project.includes(value) || type.includes(value)
            ? "" : "none";
    });

});
</script>

<!-- REALTIME -->
<script>
setInterval(()=>location.reload(),10000);
</script>

</body>
</html>