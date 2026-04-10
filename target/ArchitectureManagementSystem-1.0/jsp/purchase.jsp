<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Purchase</title>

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
<a href="measurement" class="block p-3 rounded-lg hover:bg-blue-100">Measurement</a>

<a href="purchase" class="block p-3 rounded-lg bg-blue-500 text-white">
Purchase
</a>

<a href="dispatch" class="block p-3 rounded-lg hover:bg-blue-100">Dispatch</a>
<a href="payment" class="block p-3 rounded-lg hover:bg-blue-100">Payment</a>
<a href="installation" class="block p-3 rounded-lg hover:bg-blue-100">Installation</a>

<a href="login" class="block p-3 rounded-lg text-red-500 hover:bg-red-100">Logout</a>

</nav>

</div>


<!-- Main Content -->
<div class="flex-1 p-6">

<h1 class="text-xl font-semibold mb-6">Purchase</h1>


<!-- Select Project -->
<div class="bg-white p-4 rounded-lg shadow mb-6">

<label class="font-medium">Select Project:</label>

<form method="get" action="purchase">

<select name="projectId"
onchange="if(this.value!=''){ this.form.submit(); }"
class="w-full mt-2 border p-2 rounded-lg">
<option value="">Select Project</option>

<c:forEach var="p" items="${projects}">
<option value="${p.id}" ${p.id == selectedProjectId ? 'selected' : ''}>
${p.projectName}
</option>
</c:forEach>

</select>

</form>

</div>


<!-- General Details -->
<div class="bg-white p-5 rounded-lg shadow mb-6">

<h2 class="font-semibold mb-4">General Details</h2>

<div class="grid grid-cols-2 gap-4">

<div>
<label class="text-sm">Project Name</label>
<input type="text" value="${project.projectName}" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">Assigned To</label>
<input type="text" value="${project.manager}" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">Client Name</label>
<input type="text" value="${project.client}" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">Start Date</label>
<input type="date" value="${project.startDate}" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">End Date</label>
<input type="date" value="${project.endDate}" class="w-full border p-2 rounded-lg" readonly>
</div>

</div>

</div>


<!-- Architect Details -->
<div class="bg-white p-5 rounded-lg shadow mb-6">

<h2 class="font-semibold mb-4">Architect Details</h2>

<div class="grid grid-cols-2 gap-4">

<div>
<label class="text-sm">Architect Name</label>
<input type="text" value="${project.architectName}" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">Company Name</label>
<input type="text" value="${project.companyName}" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">Architect Phone</label>
<input type="text" value="${project.architectPhone}" class="w-full border p-2 rounded-lg" readonly>
</div>

<div>
<label class="text-sm">Architect Email</label>
<input type="email" value="${project.architectEmail}" class="w-full border p-2 rounded-lg" readonly>
</div>

</div>

</div>


<!-- Upload Section -->
<div class="bg-white p-5 rounded-lg shadow mb-6">

<h2 class="font-semibold mb-4 text-center">
Purchase Uploading
</h2>

<form action="uploadPurchase" method="post" enctype="multipart/form-data">

<input type="hidden" name="projectId"
value="${selectedProjectId != null ? selectedProjectId : ''}">

<div class="border-2 border-dashed border-blue-400 p-10 text-center rounded-lg">

<p class="text-gray-500">
Upload your purchase file here
</p>

<input type="file" name="file" class="mt-4" required>

</div>

<div class="mt-4">

<button class="bg-blue-500 text-white px-6 py-2 rounded-lg"
>
Submit
</button>

</div>

</form>

</div>


<!-- Uploaded Files -->
<div class="bg-white p-5 rounded-lg shadow">

<h2 class="font-semibold mb-4">Uploaded Files</h2>

<table class="w-full border">

<tr class="bg-gray-200">
<th class="p-3 text-left">No</th>
<th class="p-3">Purchase File</th>
<th class="p-3">Upload Date</th>
<th class="p-2">View</th>
<th class="p-2">Download</th>
<th class="p-2">Delete</th>
</tr>

<tbody class="text-gray-600">

<c:if test="${not empty files}">
<c:forEach var="f" items="${files}" varStatus="loop">

<tr class="border-t hover:bg-gray-50 transition">

<td class="p-3">${loop.index + 1}</td>

<td class="p-3 font-medium text-gray-800 break-all">
${f.fileName}
</td>

<td class="p-3">
${f.uploadDate}
</td>

<td class="p-2">
<a href="${pageContext.request.contextPath}/uploads/${f.fileName}"
target="_blank"
class="bg-blue-600 text-white px-3 py-1 rounded">
View
</a>
</td>

<td class="p-2">
<a href="uploads/${f.fileName}" download
class="bg-gray-800 text-white px-3 py-1 rounded">
Download
</a>
</td>

<td class="p-2">
<a href="deletePurchase?id=${f.id}&projectId=${selectedProjectId}"
onclick="return confirm('Delete this file?')"
class="bg-red-600 text-white px-3 py-1 rounded">
Delete
</a>
</td>

</tr>

</c:forEach>
</c:if>

<c:if test="${empty files}">
<tr>
<td colspan="6" class="text-center p-4 text-gray-500">
No files uploaded
</td>
</tr>
</c:if>

</tbody>

</table>

</div>

</div>
</div>

</body>
</html>