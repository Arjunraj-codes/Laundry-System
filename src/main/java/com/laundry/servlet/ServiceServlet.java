package com.laundry.servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.laundry.dao.ServiceDAO;
import com.laundry.model.Service;

@WebServlet("/services")
public class ServiceServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final ServiceDAO dao = new ServiceDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            req.setAttribute("services", dao.getAll());
        } catch (Exception e) {
            req.setAttribute("error", "Database error: " + e.getMessage());
        }
        req.getRequestDispatcher("/WEB-INF/views/services.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        HttpSession session = req.getSession();
        try {
            if ("delete".equals(action)) {
                dao.delete(Integer.parseInt(req.getParameter("id")));
                session.setAttribute("flash", "Service deleted.");
            } else {
                String name = req.getParameter("name").trim();
                double price = Double.parseDouble(req.getParameter("price"));
                if (name.isEmpty() || price <= 0) {
                    session.setAttribute("flashError", "Enter a name and a price greater than 0.");
                } else {
                    dao.add(new Service(name, price));
                    session.setAttribute("flash", "Service added.");
                }
            }
        } catch (java.sql.SQLIntegrityConstraintViolationException e) {
            session.setAttribute("flashError", "Cannot delete: this service is used in existing orders.");
        } catch (NumberFormatException e) {
            session.setAttribute("flashError", "Price must be a number.");
        } catch (Exception e) {
            session.setAttribute("flashError", "Error: " + e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/services");
    }
}
