<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>

<%
    // Session Security
    if(session.getAttribute("admin") == null){
        response.sendRedirect("../login.jsp");
        return;
    }
%>

<!-- Sidebar -->
<div class="w-64 bg-gray-900 min-h-screen text-white p-6 fixed left-0 top-0">

    <!-- Logo / Title -->
    <h2 class="text-2xl font-bold mb-8 text-center">
        AMS Admin
    </h2>

    <!-- Navigation Menu -->
    <ul class="space-y-3 text-sm">

        <!-- Dashboard -->
        <li>
            <a href="<%= request.getContextPath() %>/AdminDashboard"
               class="block px-3 py-2 rounded hover:bg-gray-800 hover:text-indigo-400 transition">
               Dashboard
            </a>
        </li>


        <!-- Presentation -->
		<a href="<%= request.getContextPath() %>/admin/presentation"
		class="block px-3 py-2 rounded hover:bg-gray-800 hover:text-indigo-400 transition">
		Presentation
		</a>
        <!-- Quotation -->
        <li>
            <a href="<%= request.getContextPath() %>/admin/quotations"
               class="block px-3 py-2 rounded hover:bg-gray-800 hover:text-indigo-400 transition">
               Quotation
            </a>
        </li>
        
                <li>
            <a href="<%= request.getContextPath() %>/admin/Measurements"
               class="block px-3 py-2 rounded hover:bg-gray-800 hover:text-indigo-400 transition">
               Measurement
            </a>
        </li>

        <!-- Purchase -->
        <li>
            <a href="<%= request.getContextPath() %>/admin/purchase"
               class="block px-3 py-2 rounded hover:bg-gray-800 hover:text-indigo-400 transition">
               Purchase
            </a>
        </li>

        <!-- Dispatch -->
        <li>
            <a href="<%= request.getContextPath() %>/admin/dispatch"
               class="block px-3 py-2 rounded hover:bg-gray-800 hover:text-indigo-400 transition">
               Dispatch
            </a>
        </li>

        <!-- Payment -->
        <li>
            <a href="<%= request.getContextPath() %>/admin/payment"
               class="block px-3 py-2 rounded hover:bg-gray-800 hover:text-indigo-400 transition">
               Payment
            </a>
        </li>

        <!-- Installation -->
        <li>
            <a href="<%= request.getContextPath() %>/admin/installation"
               class="block px-3 py-2 rounded hover:bg-gray-800 hover:text-indigo-400 transition">
               Installation
            </a>
        </li>

        <!-- Logout -->
        <li class="pt-6 border-t border-gray-700">
            <a href="<%= request.getContextPath() %>/AdminLogoutController"
               class="block px-3 py-2 rounded hover:bg-red-600 transition">
               Logout
            </a>
        </li>

    </ul>

</div>
