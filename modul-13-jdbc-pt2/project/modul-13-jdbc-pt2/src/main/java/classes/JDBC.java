package classes;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.PreparedStatement;

public class JDBC {

    Connection con;
    Statement stmt;
    PreparedStatement pstmt;

    public boolean isConnected;
    public String message;

    // Konstruktor untuk koneksi database
    public JDBC() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            String url = "jdbc:mysql://localhost:3306/test?useSSL=false&serverTimezone=Asia/Jakarta";

            con = DriverManager.getConnection(url, "root", "Fembi.3206");

            stmt = con.createStatement();

            isConnected = true;
            message = "DB connected";

        } catch (Exception e) {
            isConnected = false;
            message = e.getMessage();
        }
    }

    // Guided: INSERT, UPDATE, DELETE menggunakan Statement
    public void runQuery(String query) {
        try {
            if (stmt == null) {
                message = "Statement belum siap (koneksi gagal)";
                return;
            }

            int result = stmt.executeUpdate(query);
            message = "info: " + result + " rows affected";

        } catch (Exception e) {
            message = e.getMessage();
        }
    }

    // Guided: SELECT menggunakan Statement
    public ResultSet getData(String query) {
        ResultSet rs = null;

        try {
            if (stmt == null) {
                message = "Statement belum siap (koneksi gagal)";
                return null;
            }

            rs = stmt.executeQuery(query);

        } catch (Exception e) {
            message = e.getMessage();
        }

        return rs;
    }

    // Unguided: INSERT, UPDATE, DELETE menggunakan PreparedStatement
    public int executeUpdate(String query, Object... params) {
        try {
            if (con == null) {
                message = "Koneksi database belum tersedia";
                return -1;
            }

            try (PreparedStatement ps = con.prepareStatement(query)) {
                for (int i = 0; i < params.length; i++) {
                    ps.setObject(i + 1, params[i]);
                }

                int result = ps.executeUpdate();
                message = "info: " + result + " rows affected";
                return result;
            }

        } catch (Exception e) {
            message = e.getMessage();
            return -1;
        }
    }

    // Unguided: SELECT menggunakan PreparedStatement
    public ResultSet getPreparedData(String query, Object... params) {
        try {
            if (con == null) {
                message = "Koneksi database belum tersedia";
                return null;
            }

            pstmt = con.prepareStatement(query);

            for (int i = 0; i < params.length; i++) {
                pstmt.setObject(i + 1, params[i]);
            }

            return pstmt.executeQuery();

        } catch (Exception e) {
            message = e.getMessage();
            return null;
        }
    }

    // Menutup koneksi database
    public void disconnect() {
        try {
            if (pstmt != null) {
                pstmt.close();
            }

            if (stmt != null) {
                stmt.close();
            }

            if (con != null) {
                con.close();
            }

            isConnected = false;
            message = "DB disconnected";

        } catch (Exception e) {
            message = e.getMessage();
        }
    }
}
