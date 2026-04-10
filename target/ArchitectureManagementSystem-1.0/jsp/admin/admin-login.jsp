<!DOCTYPE html>
<html>
<head>
<title>Admin Login - AMS</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-900 flex items-center justify-center h-screen">

<div class="bg-gray-800 p-10 rounded-xl shadow-2xl w-96">

<h2 class="text-white text-3xl font-bold mb-6 text-center">
AMS Admin Panel
</h2>

<form action="<%= request.getContextPath() %>/admin/login" method="post">

<input type="email" name="email" placeholder="Admin Email"
class="w-full p-3 mb-4 rounded bg-gray-700 text-white" required>

<input type="password" name="password" placeholder="Password"
class="w-full p-3 mb-4 rounded bg-gray-700 text-white" required>

<button class="w-full bg-indigo-600 hover:bg-indigo-700 text-white p-3 rounded">
Login
</button>

<% if(request.getParameter("error") != null){ %>
<p class="text-red-400 mt-4 text-center">Invalid Login</p>
<% } %>

</form>

</div>
</body>
</html>
