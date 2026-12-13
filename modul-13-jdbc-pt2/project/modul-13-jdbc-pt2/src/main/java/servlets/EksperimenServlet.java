
package servlets;

import classes.JDBC;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EksperimenServlet",
            urlPatterns = {"/EksperimenServlet"})

public class EksperimenServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String menu = request.getParameter("m");
        String nama = request.getParameter("nama_model");
        String algoritma = request.getParameter("algoritma");
        String akurasiInput = request.getParameter("akurasi");
        String id = request.getParameter("id");

        double akurasi;

        try {
            akurasi = Double.parseDouble(akurasiInput);

            if (akurasi < 0 || akurasi > 100) {
                throw new NumberFormatException();
            }

        } catch (Exception e) {
            if ("upd".equals(menu)) {
                response.sendRedirect(
                    "editeksperimen.jsp?id=" + id + "&error=1"
                );
            } else {
                response.sendRedirect(
                    "tambaheksperimen.jsp?error=1"
                );
            }
            return;
        }

        JDBC db = new JDBC();

        if (db.isConnected) {

            if ("upd".equals(menu)) {

                db.executeUpdate(
                    "UPDATE eksperimen SET nama_model=?, algoritma=?, akurasi=? WHERE id=?",
                    nama, algoritma, akurasi, id
                );

            } else {

                db.executeUpdate(
                    "INSERT INTO eksperimen (nama_model, algoritma, akurasi) VALUES (?, ?, ?)",
                    nama, algoritma, akurasi
                );
            }

            db.disconnect();

            response.sendRedirect("daftareksperimen.jsp");

        } else {
            response.getWriter().println(
                "Koneksi database gagal: " + db.message
            );
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
