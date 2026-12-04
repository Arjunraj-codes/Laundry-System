package com.laundry.dao;

import java.sql.*;
import java.util.*;
import com.laundry.model.*;
import com.laundry.util.DBUtil;

public class OrderDAO {

    public int create(Order o) throws SQLException {
        String orderSql = "INSERT INTO orders(customer_id, order_date, delivery_date, discount_percent) VALUES(?,?,?,?)";
        String itemSql  = "INSERT INTO order_items(order_id, service_id, quantity, unit_price) VALUES(?,?,?,?)";
        try (Connection con = DBUtil.getConnection()) {
            con.setAutoCommit(false);
            try (PreparedStatement ps = con.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS)) {
                ps.setInt(1, o.getCustomerId());
                ps.setDate(2, o.getOrderDate());
                ps.setDate(3, o.getDeliveryDate());
                ps.setDouble(4, o.getDiscountPercent());
                ps.executeUpdate();
                int orderId;
                try (ResultSet keys = ps.getGeneratedKeys()) {
                    keys.next();
                    orderId = keys.getInt(1);
                }
                try (PreparedStatement ip = con.prepareStatement(itemSql)) {
                    for (OrderItem i : o.getItems()) {
                        ip.setInt(1, orderId);
                        ip.setInt(2, i.getServiceId());
                        ip.setInt(3, i.getQuantity());
                        ip.setDouble(4, i.getUnitPrice());
                        ip.addBatch();
                    }
                    ip.executeBatch();
                }
                con.commit();
                return orderId;
            } catch (SQLException e) {
                con.rollback();
                throw e;
            }
        }
    }

    private static final String SELECT_ORDER =
        "SELECT o.*, c.name AS cname, c.phone AS cphone, c.address AS caddress " +
        "FROM orders o JOIN customers c ON o.customer_id = c.id ";

    private Order map(ResultSet rs) throws SQLException {
        Order o = new Order();
        o.setId(rs.getInt("id"));
        o.setCustomerId(rs.getInt("customer_id"));
        o.setCustomerName(rs.getString("cname"));
        o.setCustomerPhone(rs.getString("cphone"));
        o.setCustomerAddress(rs.getString("caddress"));
        o.setOrderDate(rs.getDate("order_date"));
        o.setDeliveryDate(rs.getDate("delivery_date"));
        o.setStatus(rs.getString("status"));
        o.setPaymentStatus(rs.getString("payment_status"));
        o.setDiscountPercent(rs.getDouble("discount_percent"));
        return o;
    }

    private void loadItems(Connection con, Order o) throws SQLException {
        String sql = "SELECT oi.*, s.name FROM order_items oi JOIN services s ON oi.service_id = s.id WHERE oi.order_id=?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, o.getId());
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderItem i = new OrderItem();
                    i.setServiceId(rs.getInt("service_id"));
                    i.setServiceName(rs.getString("name"));
                    i.setQuantity(rs.getInt("quantity"));
                    i.setUnitPrice(rs.getDouble("unit_price"));
                    o.getItems().add(i);
                }
            }
        }
    }

   
    public List<Order> getAll(String status, String search) throws SQLException {
        List<Order> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(SELECT_ORDER + "WHERE 1=1 ");
        List<String> params = new ArrayList<>();
        if (status != null && !status.isEmpty()) { sql.append("AND o.status=? "); params.add(status); }
        if (search != null && !search.trim().isEmpty()) {
            sql.append("AND (c.name LIKE ? OR c.phone LIKE ? OR o.id = ?) ");
            params.add("%" + search.trim() + "%");
            params.add("%" + search.trim() + "%");
            params.add(search.trim().matches("\\d+") ? search.trim() : "0");
        }
        sql.append("ORDER BY o.id DESC");
        try (Connection con = DBUtil.getConnection(); PreparedStatement ps = con.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) ps.setString(i + 1, params.get(i));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(map(rs));
            }
            for (Order o : list) loadItems(con, o);
        }
        return list;
    }

    public Order getById(int id) throws SQLException {
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(SELECT_ORDER + "WHERE o.id=?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                Order o = map(rs);
                loadItems(con, o);
                return o;
            }
        }
    }

    public void updateStatus(int id, String status) throws SQLException {
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("UPDATE orders SET status=? WHERE id=?")) {
            ps.setString(1, status);
            ps.setInt(2, id);
            ps.executeUpdate();
        }
    }

    public void updatePayment(int id, String paymentStatus) throws SQLException {
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("UPDATE orders SET payment_status=? WHERE id=?")) {
            ps.setString(1, paymentStatus);
            ps.setInt(2, id);
            ps.executeUpdate();
        }
    }

    public void delete(int id) throws SQLException {
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM orders WHERE id=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}
