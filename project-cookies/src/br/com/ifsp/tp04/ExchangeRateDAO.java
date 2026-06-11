package br.com.ifsp.tp04;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

/**
 * Stiven Richardy Silva Rodrigues
 * Guilherme Mendes de Sousa
 */
public class ExchangeRateDAO {
    // A URL volta a ser dinâmica
    private String jdbcURL;
    private Connection jdbcConnection;

    public ExchangeRateDAO(String jdbcURL) {
        this.jdbcURL = jdbcURL;
        createTableAndSeedIfNotExists();
    }

    protected void connect() throws SQLException {
        if (jdbcConnection == null || jdbcConnection.isClosed()) {
            try {
                Class.forName("org.sqlite.JDBC");
            } catch (ClassNotFoundException e) {
                throw new SQLException(e);
            }
            jdbcConnection = DriverManager.getConnection(jdbcURL);
        }
    }

    protected void disconnect() throws SQLException {
        if (jdbcConnection != null && !jdbcConnection.isClosed()) {
            jdbcConnection.close();
        }
    }

    private void createTableAndSeedIfNotExists() {
        String createSql = "CREATE TABLE IF NOT EXISTS exchange_rate ("
                + " id INTEGER PRIMARY KEY AUTOINCREMENT,"
                + " currency_code TEXT NOT NULL UNIQUE,"
                + " rate REAL NOT NULL"
                + ");";
        String countSql = "SELECT COUNT(*) AS total FROM exchange_rate";

        try {
            connect();
            Statement stmt = jdbcConnection.createStatement();
            stmt.executeUpdate(createSql);

            ResultSet rs = stmt.executeQuery(countSql);
            if (rs.next() && rs.getInt("total") == 0) {
                stmt.executeUpdate("INSERT INTO exchange_rate (currency_code, rate) VALUES ('USD', 5.15)");
                stmt.executeUpdate("INSERT INTO exchange_rate (currency_code, rate) VALUES ('EUR', 5.55)");
                stmt.executeUpdate("INSERT INTO exchange_rate (currency_code, rate) VALUES ('GBP', 6.45)");
                stmt.executeUpdate("INSERT INTO exchange_rate (currency_code, rate) VALUES ('JPY', 0.033)");
            }
            rs.close();
            stmt.close();
            disconnect();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<ExchangeRate> getAllRates() throws SQLException {
        List<ExchangeRate> list = new ArrayList<>();
        connect();
        Statement stmt = jdbcConnection.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT * FROM exchange_rate");
        while (rs.next()) {
            list.add(new ExchangeRate(rs.getInt("id"), rs.getString("currency_code"), rs.getFloat("rate")));
        }
        rs.close();
        stmt.close();
        disconnect();
        return list;
    }

    public ExchangeRate getRateByCode(String code) throws SQLException {
        ExchangeRate rate = null;
        connect();
        PreparedStatement stmt = jdbcConnection.prepareStatement("SELECT * FROM exchange_rate WHERE currency_code = ?");
        stmt.setString(1, code);
        ResultSet rs = stmt.executeQuery();
        if (rs.next()) {
            rate = new ExchangeRate(rs.getInt("id"), rs.getString("currency_code"), rs.getFloat("rate"));
        }
        rs.close();
        stmt.close();
        disconnect();
        return rate;
    }
}