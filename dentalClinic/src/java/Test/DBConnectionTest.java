package Test;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class DBConnectionTest {
    public static void main(String[] args) {
        String url = "jdbc:sqlserver://localhost:1433;databaseName=DentalClinic;encrypt=true;trustServerCertificate=true";
        String user = "huylq";
        String password = "123";

        try {
            // Load driver
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            
            // Connect
            Connection conn = DriverManager.getConnection(url, user, password);
            System.out.println("✅ Connected to database successfully!");
            
            // Check Users table
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT id, username, email, password_hash, role, status FROM Users");
            
            System.out.println("\n📋 Users in database:");
            System.out.println("=".repeat(70));
            while (rs.next()) {
                System.out.println("ID: " + rs.getInt("id"));
                System.out.println("Username: " + rs.getString("username"));
                System.out.println("Email: " + rs.getString("email"));
                System.out.println("Password Hash: " + rs.getString("password_hash"));
                System.out.println("Role: " + rs.getInt("role"));
                System.out.println("Status: " + rs.getString("status"));
                System.out.println("-".repeat(70));
            }
            
            // Check Doctors table
            Statement stmt2 = conn.createStatement();
            ResultSet rs2 = stmt2.executeQuery("SELECT TOP 5 id, name, specialization, is_active FROM Doctor");
            
            System.out.println("\n👨‍⚕️ Doctors in database (first 5):");
            System.out.println("=".repeat(70));
            while (rs2.next()) {
                System.out.println("ID: " + rs2.getLong("id"));
                System.out.println("Name: " + rs2.getString("name"));
                System.out.println("Specialization: " + rs2.getString("specialization"));
                System.out.println("Active: " + rs2.getInt("is_active"));
                System.out.println("-".repeat(70));
            }
            
            conn.close();
            
        } catch (Exception e) {
            System.out.println("❌ Error: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
