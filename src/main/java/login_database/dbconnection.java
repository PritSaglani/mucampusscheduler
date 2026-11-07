package login_database;

import java.sql.Connection;

public class dbconnection {

    public static Connection getConnection() {
        try {
            return DBUtil.getConnection();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}