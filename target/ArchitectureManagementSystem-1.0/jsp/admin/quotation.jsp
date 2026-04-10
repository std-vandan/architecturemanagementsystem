<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    if(session.getAttribute("admin") == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Quotation Records</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100">

<%@ include file="includes/sidebar.jsp" %>
<%@ include file="includes/header.jsp" %>

<div class="ml-64 p-10">

<h2 class="text-3xl font-bold mb-8 text-gray-800">
All Quotation Records
</h2>

<div class="bg-white shadow-lg rounded-lg p-6">

<!-- SEARCH -->
<div class="flex justify-end mb-4">
<input type="text" id="searchInput"
placeholder="Search by project or date..."
class="border rounded px-4 py-2 w-64 focus:ring-2 focus:ring-indigo-400">
</div>

<div class="overflow-x-auto">

<table class="w-full text-left">

<thead>
<tr class="bg-gradient-to-r from-purple-600 to-indigo-600 text-white">
<th class="p-3">No</th>
<th class="p-3">Project</th>
<th class="p-3">Client</th>
<th class="p-3">Phone</th>
<th class="p-3">Amount</th>
<th class="p-3">Date</th>
<th class="p-3">PDF</th>
<th class="p-3">Action</th>
</tr>
</thead>

<tbody class="bg-gray-50" id="quotationTable">

<c:set var="count" value="1" />

<c:forEach var="q" items="${quotations}">

<tr class="border-b hover:bg-gray-100">

<td class="p-3">${count}</td>
<c:set var="count" value="${count + 1}" />

<td class="p-3">${q.projectName}</td>
<td class="p-3">${q.client}</td>
<td class="p-3">${q.architectPhone}</td>
<td class="p-3">₹ ${q.amount}</td>
<td class="p-3">${q.uploadDate}</td>

<td class="p-3">
<a href="<%=request.getContextPath()%>/uploads/${q.fileName}"
class="text-indigo-600 hover:underline break-all"
target="_blank">
${q.fileName}
</a>
</td>

<td class="p-3 space-x-2">

<a href="<%=request.getContextPath()%>/uploads/${q.fileName}"
download
class="bg-green-500 hover:bg-green-600 text-white px-3 py-1 rounded text-sm">
Download
</a>

<a href="<%=request.getContextPath()%>/admin/deleteQuotation?id=${q.id}&projectId=${q.projectId}"
onclick="return confirm('Delete this quotation?')"
class="bg-red-500 hover:bg-red-600 text-white px-3 py-1 rounded text-sm">
Delete
</a>

</td>

</c:forEach>

</tbody>

</table>

</div>

</div>

</div>

<!-- ✅ FIXED SEARCH -->
<script>
document.addEventListener("DOMContentLoaded", function(){

    const input = document.getElementById("searchInput");

    input.addEventListener("keyup", function(){

        let value = this.value.toLowerCase();
        let rows = document.querySelectorAll("#quotationTable tr");

        rows.forEach(row => {

            let project = row.cells[1]?.innerText.toLowerCase(); // Project column
            let date = row.cells[5]?.innerText.toLowerCase();    // Date column

            if(project.includes(value) || date.includes(value)){
                row.style.display = "";
            } else {
                row.style.display = "none";
            }

        });

    });

});
</script>

<!-- AUTO REFRESH -->
<script>
setInterval(() => {
    location.reload();
}, 10000);
</script>

</body>
</html>