package dal;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBContext {

    protected Connection connection;

    /**
     * Gets a connection to the database
     *
     * @return A Connection object or null if connection fails
     */
    public Connection getConnection() {
        try {
            // Load JDBC driver
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

            // Set database connection details
            String url = "jdbc:sqlserver://localhost:1433;databaseName=TeaShop2";
            String user = "sa";
            String password = "123";

            // Attempt to connect
            connection = DriverManager.getConnection(url, user, password);
            return connection;

        } catch (ClassNotFoundException e) {
            System.err.println("JDBC Driver not found: " + e.getMessage());
        } catch (SQLException e) {
            System.err.println("Database connection failed: " + e.getMessage());
        }

        return null;
    }

    public static void main(String[] args) {
        DBContext db = new DBContext();
        Connection conn = db.getConnection();

        if (conn != null) {
            System.out.println("Connection successful: " + conn);
        } else {
            System.out.println("Connection failed.");
        }
    }
}
