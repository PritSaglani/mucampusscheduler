package login_database;
import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;
import java.sql.Connection;
import java.sql.SQLException;

public class DBUtil {
    private static final HikariDataSource ds;

    static {
        HikariConfig c = new HikariConfig();
        c.setDriverClassName("com.mysql.cj.jdbc.Driver");
        c.setJdbcUrl(System.getenv("DB_URL"));
        c.setUsername(System.getenv("DB_USERNAME"));
        c.setPassword(System.getenv("DB_PASSWORD"));
        c.setMaximumPoolSize(5);
        c.setMinimumIdle(2);
        ds = new HikariDataSource(c);
    }

    public static Connection getConnection() throws SQLException {
        return ds.getConnection();
    }
}