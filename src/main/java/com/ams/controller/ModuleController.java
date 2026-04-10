package com.ams.controller;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class ModuleController {

    public void loadModule(HttpServletRequest request,
                           HttpServletResponse response)
            throws IOException, ServletException {

        String module = request.getParameter("module");

        if (module != null && !module.trim().isEmpty()) {

            RequestDispatcher rd =
                    request.getRequestDispatcher("jsp/" + module + ".jsp");
            rd.forward(request, response);

        } else {
            response.sendRedirect("jsp/dashboard.jsp");
        }
    }
}