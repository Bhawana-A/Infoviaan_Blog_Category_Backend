package com.infoviaan.dao;

import java.sql.*;
import org.mindrot.jbcrypt.BCrypt; 
import com.infoviaan.model.Admin;
import com.infoviaan.util.DBConnection;

public class AdminDao {

	public Admin login(String userInput, String plainPassword) {

	    String sql = "SELECT * FROM Admin WHERE username=? OR email=?";

	    try (Connection conn = DBConnection.getConnection();
	         PreparedStatement ps = conn.prepareStatement(sql)) {

	        ps.setString(1, userInput);
	        ps.setString(2, userInput);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {

	            String hashedPassword = rs.getString("password");

	            if (BCrypt.checkpw(plainPassword, hashedPassword)) {

	                Admin admin = new Admin();

	                admin.setAdminId(rs.getInt("admin_id"));
	                admin.setUsername(rs.getString("username"));
	                admin.setEmail(rs.getString("email"));
	                admin.setFullName(rs.getString("full_name"));

	                return admin;
	            }
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return null;
	}
    // 2. REGISTER NEW ADMIN (Password Hash karke save karein)
    public boolean registerAdmin(Admin admin) {
        String sql = "INSERT INTO Admin(username, password, email,full_name) VALUES (?, ?, ?,?)";
        
        // Plain password ko Hash mein convert karna
        String hashedPassword = BCrypt.hashpw(admin.getPassword(), BCrypt.gensalt());
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, admin.getUsername());
            ps.setString(2, hashedPassword); // Encrypted password store ho raha hai
            ps.setString(3, admin.getEmail());
            ps.setString(4, admin.getFullName());
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}