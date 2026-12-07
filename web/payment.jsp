<%@ page import="config.Database" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Payment | Cleaning Kamar Kost</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
/* ===== SEMUA STYLE SAMA PERSIS ===== */
body { margin:0; }
        /* LOGO */
        .logo {
            font-size: 28px;
            font-weight: 700;
        }
        .logo .blue { color: blue; }
        .logo .red { color: red; }
        /* NOTIF */
        .notif-box {
            border-radius: 16px;
            border: 3px solid #ffc107;
            padding: 8px;
        }
        .notif-btn {
            background-color: #ffc107;
            border-radius: 20px;
            padding: 6px 14px;
            font-weight: 600;
        }
        /* NAVBAR */
        .nav-link-custom {
            color: #000;
            font-weight: 600;
            position: relative;
            text-decoration: none;
        }

        .nav-link-custom.active::after {
            content: "";
            position: absolute;
            bottom: -12px;
            left: 0;
            width: 100%;
            height: 4px;
            background: #0d6efd;
            border-radius: 4px;
        }
.hero {
    min-height:100vh;
    background:linear-gradient(rgba(0,0,0,.55),rgba(0,0,0,.55)),
    url("assets/img/bg.png");
    background-size:cover;
    background-position:center;
    padding-top:80px;
    color:white;
}
.order-card {
    background:#fff; border-radius:28px; padding:36px;
    margin-bottom:80px; color:#000;
    box-shadow:0 20px 50px rgba(0,0,0,.25),0 10px 20px rgba(0,0,0,.15);
}
.price { color:#0d6efd; font-weight:700; }
        /* FOOTER */
        footer {
            background: #2b2d2f;
            color: white;
            margin-top: 0px;
        }

        .mark {
            background : #2b2d2f;
            color : white;
            text-align : center;
        }
</style>
</head>
<%
Integer userId = (Integer) session.getAttribute("user_id");
if (userId == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<%
/* ===== AMBIL DATA DARI KAMAR_KOST.JSP ===== */
String namaLayanan = request.getParameter("nama_layanan");
String jenis = request.getParameter("jenis_layanan");
String durasi = request.getParameter("durasi");
String totalHarga = request.getParameter("total_harga");

/* ===== INSERT DATABASE ===== */
Connection conn = null;
PreparedStatement ps = null;

try {
    conn = Database.getConnection();

    String sql = "INSERT INTO orders (user_id, nama_layanan, jenis_layanan, durasi, harga, status) VALUES (?,?,?,?,?,?)";
    ps = conn.prepareStatement(sql);

    ps.setInt(1, userId); // 🔥 INI KUNCINYA
    ps.setString(2, namaLayanan);
    ps.setString(3, jenis);
    ps.setInt(4, Integer.parseInt(durasi));
    ps.setInt(5, Integer.parseInt(totalHarga));
    ps.setString(6, "sudah bayar");

    ps.executeUpdate();
} catch(Exception e) {
    out.println("ERROR: " + e.getMessage());
}
%>

<body>
<script>
document.addEventListener("DOMContentLoaded", function () {

  const notifModal = document.getElementById("notifPopup");
  const notifBody = document.getElementById("notifBody");

  notifModal.addEventListener("show.bs.modal", function () {

    notifBody.innerHTML = "<p class='text-muted'>Memuat notifikasi...</p>";

    fetch("<%= request.getContextPath() %>/notifications")
      .then(res => res.json())
      .then(data => {

        notifBody.innerHTML = "";

        if (!data || data.length === 0) {
          notifBody.innerHTML = "<p class='text-muted'>Tidak ada notifikasi</p>";
          return;
        }

        data.forEach(function(n) {
          notifBody.innerHTML +=
            "<div class='notif-item mb-3 text-dark'>" +
              "🔔 " + n.message +
              "<div class='text-muted small'>" + n.created_at + "</div>" +
            "</div><hr>";
        });

      })
      .catch(err => {
        notifBody.innerHTML = "<p class='text-danger'>Gagal memuat notifikasi</p>";
        console.error(err);
      });

  });

});
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<!-- NAVBAR -->
<nav class="navbar bg-white shadow-sm px-5 py-3 d-flex justify-content-between">

    <div class="d-flex align-items-center gap-4">
        <div class="logo">
            <span class="blue">Rapi</span><span class="red">.in</span>
        </div>

        <a href="dashboard.jsp" class="nav-link-custom">Dashboard</a>
        <a href="order.jsp" class="nav-link-custom active">Order</a>
        <a href="riwayat.jsp" class="nav-link-custom">Riwayat</a>
    </div>

<div class="d-flex align-items-center gap-3">
    <a href="#"
        class="notif-btn text-decoration-none text-dark"
        data-bs-toggle="modal"
        data-bs-target="#notifPopup">
        🔔 Notifikasi
    </a>

    <a href="logout"
       class="btn btn-outline-danger fw-semibold px-3 rounded-pill">
        Logout
    </a>
</div>

</nav>


<!-- HERO -->
<section class="hero">
<div class="container">

<h1 class="text-center fw-bold mb-5">Payment Cleaning Kamar Kost</h1>

<div class="row g-4 justify-content-center">

<!-- LEFT -->
<div class="col-md-6">
<div class="order-card text-center">
<h5 class="fw-bold mb-3">Scan QRIS</h5>
<img src="assets/img/qr.jpeg" width="220">
<p class="mt-3 text-muted">
Silakan scan QRIS untuk menyelesaikan pembayaran
</p>
</div>
</div>

<!-- RIGHT -->
<div class="col-md-5">
<div class="order-card">

<h5 class="fw-bold mb-4">Ringkasan Orderan</h5>

<p><strong>Layanan</strong><br><%= namaLayanan %></p>
<p><strong>Jenis Layanan</strong><br>
<%= jenis.equals("standard") ? "Cleaning Standar" : "Cleaning Intensif" %>
</p>
<p><strong>Total Durasi</strong><br><%= durasi %> jam</p>

<hr>

<p class="fw-bold">Total Harga</p>
<h4 class="price">Rp <%= String.format("%,d", Integer.parseInt(totalHarga)) %></h4>

<button
    class="btn btn-success w-100 mt-3 py-2 fw-semibold"
    onclick="window.location.href='dashboard.jsp'">
    Sudah Bayar
</button>

<p class="text-muted text-center mt-2" style="font-size:13px;">
    Pembayaran berhasil, pesanan akan diproses
</p>

</div>
</div>

</div>
</div>
</section>

<!-- FOOTER -->
<footer>
    <div class="container py-5">
        <div class="row">

            <div class="col-md-6">
                <h5>
                    <span class="text-primary">Rapi</span><span class="text-danger">.in</span>
                </h5>
                <p class="fw-bold mt-3">Head Office</p>
                <p>Rapi.in Cleaning Service</p>
                <p>Jl. Contoh No. 88, Bandung</p>
                <p>Email: support@rapiin.com</p>
                <p>Phone: 0812-3456-7890</p>
            </div>

            <div class="col-md-6">
                <h5>Find Us on Maps</h5>
                <iframe
                    src="https://www.google.com/maps?q=bandung&output=embed"
                    width="100%"
                    height="250"
                    style="border:0;"
                    loading="lazy">
                </iframe>
            </div>

        </div>
<hr>
        <div class="mark">
            © 2025 Rapi.in | Developed by Team
        </div>
    </div>
</footer>

</body>
</html>