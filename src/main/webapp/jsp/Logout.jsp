<%@ page language="java" %>
<%
    session.invalidate();
%>

<!DOCTYPE html>
<html>
<head>
<title>Logging Out</title>
<meta http-equiv="refresh" content="2;url=login.jsp">

<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 flex justify-center items-center h-screen">

<div class="bg-white p-8 rounded shadow text-center">

    <h2 class="text-xl font-semibold mb-3">Logging Out...</h2>
    <p class="text-gray-500">Redirecting to login page</p>

</div>

</body>
</html>
