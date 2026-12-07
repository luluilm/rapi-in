package controller;

import config.Database;
import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;

@WebServlet("/admin/report-hari-ini")
public class ReportHariIniServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition",
                "attachment; filename=report-hari-ini.pdf");

        try {
            // 1️⃣ INIT PDF
            Document document = new Document();
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            // 2️⃣ JUDUL
            Font titleFont = new Font(Font.FontFamily.HELVETICA, 16, Font.BOLD);
            Paragraph title = new Paragraph("LAPORAN ORDER HARI INI", titleFont);
            title.setAlignment(Element.ALIGN_CENTER);
            document.add(title);

            document.add(new Paragraph("Tanggal: " + LocalDate.now()));
            document.add(new Paragraph(" "));

            // 3️⃣ TABLE (5 KOLOM)
            PdfPTable table = new PdfPTable(4);
            table.setWidthPercentage(100);
            table.setSpacingBefore(10);

            addHeader(table, "Nama Layanan");
            addHeader(table, "Jenis Layanan");
            addHeader(table, "Durasi (jam)");
            addHeader(table, "Total Biaya");

            // 4️⃣ QUERY DATABASE
            Connection conn = Database.getConnection();
            String sql = """
                SELECT nama_layanan, jenis_layanan, durasi, harga
                FROM orders
                WHERE DATE(created_at) = CURDATE()
            """;

            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            int totalOrder = 0;
            int totalPendapatan = 0;

            while (rs.next()) {
                table.addCell(rs.getString("nama_layanan"));
                table.addCell(rs.getString("jenis_layanan"));
                table.addCell(String.valueOf(rs.getInt("durasi")));
                table.addCell("Rp " + rs.getInt("harga"));

                totalOrder++;
                totalPendapatan += rs.getInt("harga");
            }

            document.add(table);
            document.add(new Paragraph(" "));

            // 5️⃣ RINGKASAN
            Font bold = new Font(Font.FontFamily.HELVETICA, 12, Font.BOLD);
            document.add(new Paragraph("Total Order: " + totalOrder, bold));
            document.add(new Paragraph("Total Pendapatan: Rp " + totalPendapatan, bold));

            document.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void addHeader(PdfPTable table, String text) {
        PdfPCell cell = new PdfPCell(new Phrase(text));
        cell.setHorizontalAlignment(Element.ALIGN_CENTER);
        cell.setBackgroundColor(BaseColor.LIGHT_GRAY);
        table.addCell(cell);
    }
}
