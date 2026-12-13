<%-- 
    Document   : editeksperimen
    Created on : Dec 13, 2026, 4:26:26 PM
    Author     : msii
--%>


<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Eksperimen</title>
</head>
<body>

    <h2>Edit Eksperimen</h2>

    <%
        String id = request.getParameter("id");
        String nama = "";
        String algoritma = "";
        double akurasi = 0;

        JDBC db = new JDBC();

        if (db.isConnected) {
            ResultSet rs = db.getPreparedData(
                "SELECT * FROM eksperimen WHERE id=?", id
            );

            if (rs != null && rs.next()) {
                nama = rs.getString("nama_model");
                algoritma = rs.getString("algoritma");
                akurasi = rs.getDouble("akurasi");
            }

            db.disconnect();
        } else {
            out.print(db.message);
        }
    %>

    <% if ("1".equals(request.getParameter("error"))) { %>
        <p style="color:red;">
            Akurasi harus berupa angka antara 0 sampai 100!
        </p>
    <% } %>

    <form method="POST"
          action="EksperimenServlet?m=upd&id=<%=id%>">

        Nama Model:
        <input type="text" name="nama_model"
               value="<%=nama%>" maxlength="50" required>
        <br><br>

        Algoritma:
        <input type="text" name="algoritma"
               value="<%=algoritma%>" maxlength="30" required>
        <br><br>

        Akurasi (%):
        <input type="number" name="akurasi"
               value="<%=akurasi%>" min="0" max="100"
               step="any" required>
        <br><br>

        <input type="submit" value="Update">

    </form>

    <br>

    <a href="daftareksperimen.jsp">Kembali</a>

</body>
</html>
