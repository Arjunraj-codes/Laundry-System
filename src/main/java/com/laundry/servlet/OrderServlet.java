package com.laundry.servlet;

import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.laundry.dao.*;
import com.laundry.model.*;

@WebServlet("/orders")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        try {
            if ("new".equals(action)) {                      
                req.setAttribute("customers", new CustomerDAO().getAll());
                req.setAttribute("services", new ServiceDAO().getAll());
                req.setAttribute("defaultDelivery", LocalDate.now().plusDays(2).toString());
                req.getRequestDispatcher("/WEB-INF/views/newOrder.jsp").forward(req, resp);
                return;
            }
            String status = req.getParameter("status");
            String search = req.getParameter("search");
            req.setAttribute("orders", orderDAO.getAll(status, search));
            req.setAttribute("selectedStatus", status == null ? "" : status);
            req.setAttribute("search", search == null ? "" : search);
        } catch (Exception e) {
            req.setAttribute("error", "Database error: " + e.getMessage());
        }
        req.getRequestDispatcher("/WEB-INF/views/orders.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        HttpSession session = req.getSession();
        String ctx = req.getContextPath();
        try {
            if ("create".equals(action)) {
                Order o = new Order();
                o.setCustomerId(Integer.parseInt(req.getParameter("customerId")));
                o.setOrderDate(Date.valueOf(LocalDate.now()));
                String dd = req.getParameter("deliveryDate");
                o.setDeliveryDate(dd == null || dd.isEmpty() ? null : Date.valueOf(dd));
                double disc = parseDouble(req.getParameter("discount"));
                o.setDiscountPercent(Math.max(0, Math.min(100, disc)));

              
                for (Service s : new ServiceDAO().getAll()) {
                    String q = req.getParameter("qty_" + s.getId());
                    int qty = (q == null || q.isEmpty()) ? 0 : Integer.parseInt(q);
                    if (qty > 0) {
                        OrderItem item = new OrderItem();
                        item.setServiceId(s.getId());
                        item.setServiceName(s.getName());
                        item.setQuantity(qty);
                        item.setUnitPrice(s.getPrice());     
                        o.getItems().add(item);
                    }
                }
                if (o.getItems().isEmpty()) {
                    session.setAttribute("flashError", "Add at least one item to the order.");
                    resp.sendRedirect(ctx + "/orders?action=new");
                    return;
                }
                int id = orderDAO.create(o);
                resp.sendRedirect(ctx + "/bill?id=" + id);
                return;
            } else if ("status".equals(action)) {
                orderDAO.updateStatus(Integer.parseInt(req.getParameter("id")), req.getParameter("status"));
                session.setAttribute("flash", "Order status updated.");
            } else if ("pay".equals(action)) {
                orderDAO.updatePayment(Integer.parseInt(req.getParameter("id")), "PAID");
                session.setAttribute("flash", "Payment recorded.");
                if ("bill".equals(req.getParameter("from"))) {
                    resp.sendRedirect(ctx + "/bill?id=" + req.getParameter("id"));
                    return;
                }
            } else if ("delete".equals(action)) {
                orderDAO.delete(Integer.parseInt(req.getParameter("id")));
                session.setAttribute("flash", "Order deleted.");
            }
        } catch (Exception e) {
            session.setAttribute("flashError", "Error: " + e.getMessage());
        }
        resp.sendRedirect(ctx + "/orders");
    }

    private double parseDouble(String s) {
        try { return (s == null || s.isEmpty()) ? 0 : Double.parseDouble(s); }
        catch (NumberFormatException e) { return 0; }
    }
}
