<%-- 
    Document   : tambaheksperimen
    Created on : Dec 13, 2026, 4:23:41 PM
    Author     : msii
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Tambah Eksperimen</title>
</head>
<body>

    <h2>Tambah Eksperimen</h2>

    <% if ("1".equals(request.getParameter("error"))) { %>
        <p style="color:red;">
            Akurasi harus berupa angka antara 0 sampai 100!
        </p>
    <% } %>

    <form action="EksperimenServlet" method="POST">

        Nama Model:
        <input type="text" name="nama_model"
               maxlength="50" required>
        <br><br>

        Algoritma:
        <input type="text" name="algoritma"
               maxlength="30" required>
        <br><br>

        Akurasi (%):
        <input type="number" name="akurasi"
               min="0" max="100" step="any" required>
        <br><br>

        <input type="submit" value="Simpan">

    </form>

    <br>

    <a href="daftareksperimen.jsp">Kembali</a>

</body>
</html>
