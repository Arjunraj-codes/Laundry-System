package com.laundry.dao;

import java.sql.*;
import java.util.*;
import com.laundry.model.Customer;
import com.laundry.util.DBUtil;

public class CustomerDAO {
    public void add(Customer c) throws SQLException {
        String sql = "INSERT INTO customers(name, phone, email, address) VALUES(?,?,?,?)";
        try (Connection con = DBUtil.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, c.getName());
            ps.setString(2, c.getPhone());
            ps.setString(3, c.getEmail());
            ps.setString(4, c.getAddress());
            ps.executeUpdate();
        }
    }

    public List<Customer> getAll() throws SQLException {
        List<Customer> list = new ArrayList<>();
        try (Connection con = DBUtil.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery("SELECT * FROM customers ORDER BY name")) {
            while (rs.next()) {
                Customer c = new Customer(rs.getString("name"), rs.getString("phone"),
                                          rs.getString("email"), rs.getString("address"));
                c.setId(rs.getInt("id"));
                list.add(c);
            }
        }
        return list;
    }

    public void delete(int id) throws SQLException {
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM customers WHERE id=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    public int count() throws SQLException {
        try (Connection con = DBUtil.getConnection(); Statement st = con.createStatement();
             ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM customers")) {
            rs.next();
            return rs.getInt(1);
        }
    }
}
