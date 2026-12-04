package com.laundry.servlet;

import java.io.IOException;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.laundry.dao.*;
import com.laundry.model.Order;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            List<Order> all = new OrderDAO().getAll(null, null);
            int pending = 0;
            double revenue = 0, outstanding = 0;
            for (Order o : all) {
                if (!"DELIVERED".equals(o.getStatus())) pending++;
                if ("PAID".equals(o.getPaymentStatus())) revenue += o.getTotal();
                else outstanding += o.getTotal();
            }
            req.setAttribute("customerCount", new CustomerDAO().count());
            req.setAttribute("orderCount", all.size());
            req.setAttribute("pendingCount", pending);
            req.setAttribute("revenue", revenue);
            req.setAttribute("outstanding", outstanding);
            req.setAttribute("recent", all.subList(0, Math.min(5, all.size())));
        } catch (Exception e) {
            req.setAttribute("error", "Database error: " + e.getMessage());
        }
        req.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(req, resp);
    }
}
