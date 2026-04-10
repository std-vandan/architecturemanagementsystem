<%@ page import="java.util.List" %>
<%@ page import="com.ams.model.Project" %>
<%@ page import="com.ams.model.Payment" %>

<%
List<Project> projects = (List<Project>)request.getAttribute("projects");
Project project = (Project)request.getAttribute("project");
List<Payment> payments = (List<Payment>)request.getAttribute("payments");
Integer selectedProjectId = (Integer)request.getAttribute("selectedProjectId");
String tab = request.getParameter("tab");
if(tab==null){ tab="cash"; }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Payment</title>

<script src="https://cdn.tailwindcss.com"></script>

<style>
.tab-btn:hover{
transform: scale(1.05);
transition:0.2s;
}
</style>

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
<a href="purchase" class="block p-3 rounded-lg hover:bg-blue-100">Purchase</a>
<a href="dispatch" class="block p-3 rounded-lg hover:bg-blue-100">Dispatch</a>

<a href="payment" class="block p-3 rounded-lg bg-blue-500 text-white">
Payment
</a>

<a href="installation" class="block p-3 rounded-lg hover:bg-blue-100">Installation</a>
<a href="login" class="block p-3 rounded-lg text-red-500 hover:bg-red-100">Logout</a>

</nav>

</div>


<!-- MAIN -->
<div class="flex-1 p-6">

<h1 class="text-xl font-semibold mb-6">Payment</h1>


<!-- PROJECT SELECT -->
<div class="bg-white p-5 rounded-lg shadow mb-6">

<label class="font-medium">Select Project:</label>

<form method="get" action="payment">

<select name="projectId"
onchange="this.form.submit()"
class="w-full mt-2 border p-2 rounded-lg">

<option value="">Select Project</option>

<%
if(projects!=null){
for(Project p:projects){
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



<!-- PAYMENT SECTION -->
<div class="bg-white p-6 rounded-lg shadow">

<!-- TABS -->
<div class="flex gap-4 mb-6 border-b pb-4">

<button onclick="showTab(event,'cash')" 
class="tabBtn tab-btn px-5 py-2 rounded-lg shadow">
Cash
</button>

<button onclick="showTab(event,'cheque')" 
class="tabBtn tab-btn px-5 py-2 rounded-lg shadow">
Cheque
</button>

<button onclick="showTab(event,'online')" 
class="tabBtn tab-btn px-5 py-2 rounded-lg shadow">
Online
</button>

</div>



<!-- CASH PAYMENT -->
<div id="cash" class="tabContent">

<form action="saveCashPayment" method="post">

<input type="hidden" name="projectId" value="<%=selectedProjectId%>">
<input type="hidden" name="tab" value="cash">

<h2 class="font-semibold mb-4">Cash Payment</h2>

<div class="grid grid-cols-2 gap-4">

<div>
<label class="text-sm">Client Name</label>
<input type="text"
name="clientName"
value="<%=project!=null?project.getClient():""%>"
class="w-full border p-2 rounded-lg">
</div>



<div class="col-span-2">
<label class="text-sm">Amount</label>
<input type="number" name="amount" class="w-full border p-2 rounded-lg" required>
</div>

</div>

<button class="mt-6 bg-purple-600 text-white px-6 py-2 rounded-lg shadow">
Submit Payment
</button>

</form>


<table class="w-full mt-6 border border-gray-200 rounded-lg overflow-hidden shadow-sm">

<thead class="bg-gray-100 text-gray-700 text-sm">

<tr>
<th class="p-3 text-left">Payment Type</th>
<th class="p-3 text-left">Client Name</th>
<th class="p-3 text-left">Amount</th>
<th class="p-3 text-left">Date</th>
<th class="p-3 text-left">Actions</th>
</tr>

</thead>

<tbody class="text-sm">

<%
if(payments!=null){
for(Payment pay:payments){
if("cash".equalsIgnoreCase(pay.getPaymentType())){
%>

<tr class="border-t hover:bg-gray-50">

<td class="p-3 font-medium text-gray-700">Cash</td>

<td class="p-3">
<%=pay.getClientName()%>
</td>

<td class="p-3 font-semibold text-green-600">
&#8377; <%=pay.getAmount()%>
</td>

<td class="p-3">
    <%=pay.getPaymentDate()%>
</td>

<td class="p-3">

<a href="deletePayment?id=<%=pay.getId()%>&projectId=<%=selectedProjectId%>&tab=cash"
onclick="return confirm('Delete this payment?')"
class="bg-red-600 text-white px-4 py-1 rounded hover:bg-red-700">

Delete

</a>

</td>

</tr>

<%
}
}
}
%>

</tbody>

</table>

</div>



<!-- CHEQUE PAYMENT -->
<div id="cheque" class="tabContent hidden">

<form action="uploadPaymentProof" method="post" enctype="multipart/form-data">

<input type="hidden" name="projectId" value="<%=selectedProjectId%>">
<input type="hidden" name="paymentType" value="cheque">
<input type="hidden" name="tab" value="cheque">

<div class="grid grid-cols-2 gap-4 mb-4">

<div>
<label class="text-sm">Client Name</label>
<input type="text" name="clientName"
value="<%=project!=null?project.getClient():""%>"
class="w-full border p-2 rounded-lg">
</div>

<input type="file" name="files" class="border p-2 rounded-lg">

</div>

<button class="bg-purple-600 text-white px-6 py-2 rounded-lg">
Upload Cheque
</button>

</form>

<table class="w-full mt-6 border border-gray-200 rounded-lg overflow-hidden shadow-sm">

<thead class="bg-gray-100 text-gray-700 text-sm">

<tr>
<th class="p-3 text-left">Payment Type</th>
<th class="p-3 text-left">Client Name</th>
<th class="p-3 text-left">File</th>
<th class="p-3 text-left">Date</th>
<th class="p-3 text-left">Actions</th>
</tr>

</thead>

<tbody class="text-sm">

<%
if(payments!=null){
for(Payment pay:payments){
if("cheque".equalsIgnoreCase(pay.getPaymentType())){
%>


<tr class="border-t hover:bg-gray-50">

<td class="p-3 font-medium">Cheque</td>

<td class="p-3">
<%=pay.getClientName()%>
</td>

<td class="p-3 text-blue-600">
<%=pay.getFileName()%>
</td>
<td class="p-3">
    <%=pay.getPaymentDate()%>
</td>
<td class="p-3 space-x-2">

<a href="uploads/<%=pay.getFileName()%>" target="_blank"
class="px-3 py-1 text-sm bg-blue-500 text-white rounded hover:bg-blue-600">
View
</a>

<a href="uploads/<%=pay.getFileName()%>" download
class="px-3 py-1 text-sm bg-gray-700 text-white rounded hover:bg-gray-800">
Download
</a>



<a href="deletePayment?id=<%=pay.getId()%>&projectId=<%=selectedProjectId%>&projectId=cheque"
onclick="return confirm('Delete this payment?')"
class="bg-red-600 text-white px-4 py-1 rounded hover:bg-red-700">

Delete

</a>

</td>

</tr>

<%
}
}
}
%>

</tbody>

</table>

</div>



<!-- ONLINE PAYMENT -->
<div id="online" class="tabContent hidden">

<form action="uploadPaymentProof" method="post" enctype="multipart/form-data">

<input type="hidden" name="projectId" value="<%=selectedProjectId%>">
<input type="hidden" name="paymentType" value="online">
<input type="hidden" name="tab" value="online">

<div class="grid grid-cols-2 gap-4 mb-4">

<div>
<label class="text-sm">Client Name</label>
<input type="text" name="clientName"
value="<%=project!=null?project.getClient():""%>"
class="w-full border p-2 rounded-lg">
</div>

<input type="file" name="files" class="border p-2 rounded-lg">

</div>

<button class="bg-purple-600 text-white px-6 py-2 rounded-lg">
Upload Online Proof
</button>

</form>

<table class="w-full mt-6 border border-gray-200 rounded-lg overflow-hidden shadow-sm">

<thead class="bg-gray-100 text-gray-700 text-sm">

<tr>
<th class="p-3 text-left">Payment Type</th>
<th class="p-3 text-left">Client Name</th>
<th class="p-3 text-left">File</th>
<th class="p-3 text-left">Date</th>
<th class="p-3 text-left">Actions</th>
</tr>

</thead>

<tbody class="text-sm">

<%
if(payments!=null){
for(Payment pay:payments){
if("online".equalsIgnoreCase(pay.getPaymentType())){
%>

<tr class="border-t hover:bg-gray-50">

<td class="p-3 font-medium">Online</td>

<td class="p-3">
<%=pay.getClientName()%>
</td>


<td class="p-3 text-blue-600">
<%=pay.getFileName()%>
</td>
<td class="p-3">
    <%=pay.getPaymentDate()%>
</td>

<td class="p-3 space-x-2">

<a href="uploads/<%=pay.getFileName()%>" target="_blank"
class="px-3 py-1 text-sm bg-blue-500 text-white rounded hover:bg-blue-600">
View
</a>

<a href="uploads/<%=pay.getFileName()%>" download
class="px-3 py-1 text-sm bg-gray-700 text-white rounded hover:bg-gray-800">
Download
</a>



<a href="deletePayment?id=<%=pay.getId()%>&projectId=<%=selectedProjectId%>&tab=online"
onclick="return confirm('Delete this payment?')"
class="bg-red-600 text-white px-4 py-1 rounded hover:bg-red-700">

Delete

</a>

</td>

</tr>

<%
}
}
}
%>

</tbody>

</table>

</div>

</div>

</div>

</div>

<script>

function showTab(evt,tab){

document.querySelectorAll(".tabContent").forEach(t=>{
t.classList.add("hidden");
});

document.getElementById(tab).classList.remove("hidden");

document.querySelectorAll(".tabBtn").forEach(btn=>{
btn.classList.remove("bg-blue-500","text-white");
btn.classList.add("bg-gray-200");
});

evt.currentTarget.classList.remove("bg-gray-200");
evt.currentTarget.classList.add("bg-blue-500","text-white");

}

window.onload=function(){

let tab="<%=tab%>";

document.querySelectorAll(".tabContent").forEach(t=>{
t.classList.add("hidden");
});

document.getElementById(tab).classList.remove("hidden");

let btns=document.querySelectorAll(".tabBtn");

btns.forEach(b=>{
if(b.innerText.toLowerCase()==tab){
b.classList.add("bg-blue-500","text-white");
}else{
b.classList.add("bg-gray-200");
}
});

}

</script>

</body>
</html>