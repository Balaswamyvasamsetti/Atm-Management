import java.sql.*;

public class TestDBConnection {
    public static void main(String[] args) {
        System.out.println("Testing MySQL Connection...\n");
        
        // Test different connection strings
        String[] urls = {
            "jdbc:mysql://localhost:3306/bankmanagementsystem?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
            "jdbc:mysql://127.0.0.1:3306/bankmanagementsystem?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
            "jdbc:mysql://localhost:3306/bankmanagementsystem"
        };
        
        String user = "root";
        String pass = "root";
        
        for(int i = 0; i < urls.length; i++){
            System.out.println("Attempt " + (i+1) + ": " + urls[i]);
            try{
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(urls[i], user, pass);
                System.out.println("✓ SUCCESS! Connected to database\n");
                
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM login");
                if(rs.next()){
                    System.out.println("✓ Login table has " + rs.getInt(1) + " records\n");
                }
                conn.close();
                break;
            }catch(Exception e){
                System.out.println("✗ FAILED: " + e.getMessage() + "\n");
            }
        }
    }
}
