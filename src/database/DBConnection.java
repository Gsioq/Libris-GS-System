package database;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    // If the system has a DATABASE_URL environment variable, use it. Otherwise, use localhost.
    private static final String URL = System.getenv("DATABASE_URL") != null ? 
            System.getenv("DATABASE_URL") : "jdbc:postgresql://localhost:5432/library_db";

    private static final String USER = System.getenv("DATABASE_USER") != null ? 
            System.getenv("DATABASE_USER") : "postgres";

    private static final String PASSWORD = System.getenv("DATABASE_PASSWORD") != null ? 
            System.getenv("DATABASE_PASSWORD") : "Roxie0505";

    public static Connection getConnection() {
        try {
            Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("Connected to PostgreSQL successfully!");
            return conn;

        } catch (SQLException e) {
            System.out.println("Connection failed.");
            e.printStackTrace();
            return null;
        }
    }

    public static Connection connect() {
        return getConnection();
    }
}