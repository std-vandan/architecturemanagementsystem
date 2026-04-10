<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>

<%
    // Session Security Check
    if(session.getAttribute("admin") == null){
        response.sendRedirect("../login.jsp");
        return;
    }
%>

<!-- Header -->
<div class="ml-64 bg-white shadow p-4 flex justify-between items-center">

    <!-- Left Title -->
    <h1 class="text-xl font-semibold text-gray-800">
        Admin Panel
    </h1>

    <!-- Right User Info -->
    <div class="text-gray-600 flex items-center gap-4">

        <span>
            Welcome,
            <span class="font-semibold text-indigo-600">
                <%= session.getAttribute("admin") %>
            </span>
        </span>

        <!-- Logout Button -->
        <a href="<%= request.getContextPath() %>/AdminLogoutController"
           class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded text-sm">
            Logout
        </a>

    </div>

</div>
