package com.laundry.servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.laundry.dao.OrderDAO;
import com.laundry.model.Order;

@WebServlet("/bill")
public class BillServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            Order order = new OrderDAO().getById(Integer.parseInt(req.getParameter("id")));
            if (order == null) {
                resp.sendError(404, "Order not found");
                return;
            }
            req.setAttribute("order", order);
            req.getRequestDispatcher("/WEB-INF/views/bill.jsp").forward(req, resp);
        } catch (NumberFormatException e) {
            resp.sendError(400, "Invalid order id");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
