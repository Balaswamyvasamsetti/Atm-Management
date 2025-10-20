package ASimulatorSystem;

import java.sql.*;

public class TestConnection {
    public static void main(String[] args) {
        try {
            System.out.println("Testing database connection...");
            
            // Test connection
            Conn conn = new Conn();
            
            if (conn.c != null && !conn.c.isClosed()) {
                System.out.println("✓ Database connection successful!");
                
                // Test if tables exist
                DatabaseMetaData meta = conn.c.getMetaData();
                ResultSet tables = meta.getTables(null, null, "login", null);
                
                if (tables.next()) {
                    System.out.println("✓ Tables exist in database");
                    
                    // Test sample data
                    PreparedStatement pst = conn.c.prepareStatement("SELECT COUNT(*) FROM login");
                    ResultSet rs = pst.executeQuery();
                    if (rs.next()) {
                        System.out.println("✓ Login table has " + rs.getInt(1) + " records");
                    }
                } else {
                    System.out.println("✗ Tables not found! Run database_setup.sql first");
                }
                
                conn.close();
            } else {
                System.out.println("✗ Database connection failed!");
            }
            
        } catch (Exception e) {
            System.out.println("✗ Connection test failed: " + e.getMessage());
            e.printStackTrace();
        }
    }
}