<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Rapi.in | Riwayat</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            margin: 0;
        }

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

        /* SECTION LAYANAN */
        .layanan-section {
            min-height: 100vh;
            background:
                linear-gradient(rgba(0,0,0,0.55), rgba(0,0,0,0.55)),
                url("assets/img/bg.png");
            background-size: cover;
            background-position: center;
            padding: 80px 0;
            color: white;
        }

        .layanan-title {
            text-align: center;
            font-size: 48px;
            font-weight: 700;
            margin-bottom: 60px;
        }
        
        /* TABLE*/
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
        }
        th {
            background-color: blue;
        }
        
        /* CARD */
        .service-card {
            background: white;
            color: black;
            border-radius: 20px;
            padding: 40px;
            height: 100%;
            box-shadow:
                0 18px 40px rgba(0,0,0,0.18),
                0 8px 16px rgba(0,0,0,0.12);
        }

        .service-card img {
            width: 100%;
            height: 260px;
            object-fit: cover;
            border-radius: 16px;
            margin-bottom: 16px;
        }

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
        <a href="order.jsp" class="nav-link-custom">Order</a>
        <a href="<%= request.getContextPath() %>/riwayat" class="nav-link-custom">Riwayat</a>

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

<!-- LAYANAN -->
<section class="layanan-section">
<div class="container mt-5">
    <h2 class="text-center mb-5 fw-bold text-white">Riwayat Order</h2>

    <div class="row justify-content-center">
        <div class="container-fluid px-5">

            <div class="service-card">

                <table class="table table-hover align-middle mb-0">
                    <thead class="table-primary">
                        <tr>
                            <th>Nama Layanan</th>
                            <th>Jenis</th>
                            <th>Durasi (jam)</th>
                            <th>Total Biaya</th>
                            <th>Tanggal</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                    List<String[]> orders = (List<String[]>) request.getAttribute("orders");

                    if (orders == null || orders.isEmpty()) {
                    %>
                        <tr>
                            <td colspan="5" class="text-center text-muted">
                                Belum ada riwayat order
                            </td>
                        </tr>
                    <%
                    } else {
                        for (String[] o : orders) {
                    %>
                        <tr>
                            <td><%= o[0] %></td>
                            <td><%= o[1] %></td>
                            <td><%= o[2] %> jam</td>
                            <td>Rp <%= o[3] %></td>
                            <td><%= o[4] %></td>
                        </tr>
                    <%
                        }
                    }
                    %>
                    </tbody>
                </table>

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
