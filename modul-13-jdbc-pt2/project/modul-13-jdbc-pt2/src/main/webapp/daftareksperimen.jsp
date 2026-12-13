<%-- 
    Document   : daftareksperimen
    Created on : Dec 13, 2026, 4:30:44 PM
    Author     : msii
--%>


<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Daftar Eksperimen</title>
</head>
<body>

    <h2>Daftar Eksperimen Machine Learning</h2>

    <%
        JDBC db = new JDBC();

        if (db.isConnected) {

            int total = 0;
            double rata = 0;
            double tertinggi = 0;

            ResultSet statistik = db.getData(
                "SELECT COUNT(*) AS total, " +
                "AVG(akurasi) AS rata, " +
                "MAX(akurasi) AS tertinggi " +
                "FROM eksperimen"
            );

            if (statistik != null && statistik.next()) {
                total = statistik.getInt("total");
                rata = statistik.getDouble("rata");
                tertinggi = statistik.getDouble("tertinggi");
            }
    %>

    <h3>Ringkasan Statistik</h3>

    <p>Jumlah Total Eksperimen: <%=total%></p>
    <p>Rata-rata Akurasi:
        <%=String.format("%.2f", rata)%>%
    </p>
    <p>Akurasi Tertinggi:
        <%=String.format("%.2f", tertinggi)%>%
    </p>

    <br>

    <a href="tambaheksperimen.jsp">Tambah Eksperimen</a>

    <br><br>

    <table border="1" cellpadding="8" cellspacing="0">

        <tr>
            <th>ID</th>
            <th>Nama Model</th>
            <th>Algoritma</th>
            <th>Akurasi (%)</th>
            <th>Status</th>
            <th>Aksi</th>
        </tr>

        <%
            ResultSet rs = db.getData(
                "SELECT * FROM eksperimen ORDER BY id"
            );

            while (rs != null && rs.next()) {
                double nilai = rs.getDouble("akurasi");
        %>

        <tr>
            <td><%=rs.getInt("id")%></td>
            <td><%=rs.getString("nama_model")%></td>
            <td><%=rs.getString("algoritma")%></td>
            <td><%=nilai%></td>

            <td>
                <%=nilai >= 80 ? "Baik" : "Perlu Ditingkatkan"%>
            </td>

            <td>
                <a href="editeksperimen.jsp?id=<%=rs.getInt("id")%>">
                    Update
                </a>
            </td>
        </tr>

        <%
            }

            db.disconnect();

        } else {
            out.print("Koneksi database gagal: " + db.message);
        }
        %>

    </table>

</body>
</html>