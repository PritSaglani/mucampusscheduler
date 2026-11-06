package login_database;

import java.sql.Connection;
import java.sql.DriverManager;

public class dbconnection {
    private static final String URL = System.getenv("DB_URL");

    private static final String USER = System.getenv("DB_USERNAME");

    private static final String PASSWORD = System.getenv("DB_PASSWORD");

    public static Connection getConnection() {

        //to return connection obj
        Connection con = null;

        try {

            //to register driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            //to establish connection
            con = DriverManager.getConnection(
                    URL,
                    USER,
                    PASSWORD);

        } catch (Exception e) {

            e.printStackTrace();
        }

        return con;
    }
}