package ASimulatorSystem;

import java.sql.*;  

public class Conn{
    Connection c;
    Statement s;
    
    public Conn(){  
        try{  
            Class.forName("com.mysql.cj.jdbc.Driver");  
            c = DriverManager.getConnection("jdbc:mysql://localhost:3306/bankmanagementsystem?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC","root","root");    
            s = c.createStatement();
            if(c != null && !c.isClosed()){
                System.out.println("✓ Database connected successfully!");
            }
        }catch(Exception e){ 
            System.out.println("✗ Database connection error: " + e.getMessage());
            System.out.println("Please check:");
            System.out.println("1. MySQL server is running");
            System.out.println("2. Database 'bankmanagementsystem' exists");
            System.out.println("3. Username/password is correct (root/root)");
            e.printStackTrace();
        }  
    }
    
    public void close(){
        try{
            if(s != null) s.close();
            if(c != null) c.close();
        }catch(Exception e){
            System.out.println("Error closing connection: " + e.getMessage());
        }
    }
}  
