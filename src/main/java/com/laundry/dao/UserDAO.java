package com.laundry.dao;

import java.sql.*;
import com.laundry.util.DBUtil;
import com.laundry.util.PasswordUtil;

public class UserDAO {
    public boolean validate(String username, String password) throws SQLException {
        String sql = "SELECT id FROM users WHERE username=? AND password=?";
        try (Connection con = DBUtil.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, PasswordUtil.sha256(password));
            try (ResultSet rs = ps.executeQuery()) { return rs.next(); }
        }
    }
}
