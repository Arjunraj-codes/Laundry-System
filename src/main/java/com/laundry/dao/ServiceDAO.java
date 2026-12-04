package com.laundry.dao;

import java.sql.*;
import java.util.*;
import com.laundry.model.Service;
import com.laundry.util.DBUtil;

public class ServiceDAO {
    public void add(Service s) throws SQLException {
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("INSERT INTO services(name, price) VALUES(?,?)")) {
            ps.setString(1, s.getName());
            ps.setDouble(2, s.getPrice());
            ps.executeUpdate();
        }
    }

    public List<Service> getAll() throws SQLException {
        List<Service> list = new ArrayList<>();
        try (Connection con = DBUtil.getConnection(); Statement st = con.createStatement();
             ResultSet rs = st.executeQuery("SELECT * FROM services ORDER BY name")) {
            while (rs.next()) {
                Service s = new Service(rs.getString("name"), rs.getDouble("price"));
                s.setId(rs.getInt("id"));
                list.add(s);
            }
        }
        return list;
    }

    public void delete(int id) throws SQLException {
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM services WHERE id=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}
