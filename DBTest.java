import java.sql.*;

public class DBTest {
    public static void main(String[] args) {
        try {
            String url = "jdbc:mysql://localhost:3306/hospital_db"; // replace with your DB name
            String user = "root";
            String password = "Balaraju@4212";
            Connection conn = DriverManager.getConnection(url, user, password);
            System.out.println("Connection successful!");
            conn.close();
        } catch (SQLException e) {
            System.out.println("Database error: " + e.getMessage());
        }
    }
}