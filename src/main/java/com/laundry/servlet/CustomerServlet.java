package com.laundry.servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.laundry.dao.CustomerDAO;
import com.laundry.model.Customer;

@WebServlet("/customers")
public class CustomerServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final CustomerDAO dao = new CustomerDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            req.setAttribute("customers", dao.getAll());
        } catch (Exception e) {
            req.setAttribute("error", "Database error: " + e.getMessage());
        }
        req.getRequestDispatcher("/WEB-INF/views/customers.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        HttpSession session = req.getSession();
        try {
            if ("delete".equals(action)) {
                dao.delete(Integer.parseInt(req.getParameter("id")));
                session.setAttribute("flash", "Customer deleted.");
            } else {
                String name = req.getParameter("name").trim();
                String phone = req.getParameter("phone").trim();
                if (name.isEmpty() || !phone.matches("\\d{10}")) {
                    session.setAttribute("flashError", "Name is required and phone must be 10 digits.");
                } else {
                    dao.add(new Customer(name, phone, req.getParameter("email"), req.getParameter("address")));
                    session.setAttribute("flash", "Customer added.");
                }
            }
        } catch (java.sql.SQLIntegrityConstraintViolationException e) {
            session.setAttribute("flashError", "Cannot delete: this customer has orders.");
        } catch (Exception e) {
            session.setAttribute("flashError", "Error: " + e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/customers");
    }
}
