package login_database;

import java.sql.Connection;
import java.sql.DriverManager;

public class dbconnection {
    private static final String URL = "jdbc:mysql://localhost:3306/ajt";

    private static final String USER = "root";

    private static final String PASSWORD = "";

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