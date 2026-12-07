<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Rapi.in | Dashboard</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body { margin: 0; }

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

        /* HERO */
        .hero {
            background:
                linear-gradient(rgba(0,0,0,0.45), rgba(0,0,0,0.45)),
                url("assets/img/bg.png");
            background-size: cover;
            background-position: center;
            min-height: 90vh;
            color: white;
            display: flex;
            align-items: center;
        }

        /* FEATURE */
        .feature-card {
            background-color: #ffffff;
            border-radius: 16px;
            padding: 30px;
            height: 100%;
            box-shadow:
                0 12px 30px rgba(0, 0, 0, 0.12),
                0 6px 12px rgba(0, 0, 0, 0.08);
        }

        /* BUTTON */
        .btn-yellow {
            background: #ffd54f;
            font-weight: 600;
            border-radius: 30px;
            padding: 10px 22px;
            border: none;
        }

        .btn-notif {
            background: #ffd54f;
            font-weight: 600;
            border-radius: 30px;
            padding: 8px 18px;
            text-decoration: none;
            color: black;
        }

        /* FOOTER */
        footer {
            background: #2b2d2f;
            color: white;
            margin-top: 80px;
        }

        .mark {
            background : #2b2d2f;
            color : white;
            text-align : center;
        }
    </style>
</head>

<body>

<!-- NOTIFIKASI -->
<div class="modal fade" id="notifPopup" tabindex="-1">
  <div class="modal-dialog modal-lg modal-dialog-centered">
    <div class="modal-content notif-box">

      <div class="modal-header border-0">
<button class="btn btn-warning"
        data-bs-toggle="modal"
        data-bs-target="#notifPopup">
    ✕
</button>
      </div>

      <div class="modal-body" id="notifBody">
        <p class="text-muted">Memuat notifikasi...</p>
      </div>

    </div>
  </div>
</div>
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

        <a href="dashboard.jsp" class="nav-link-custom active">Dashboard</a>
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

<!-- HERO -->
<section class="hero">
    <div class="container">
        <p class="fw-light  display-5 fst-italic">Solusi cleaning service praktis!!</p>
        <h1 class="fw-bold">
            Kami Bersihin, Kamu Santai
        </h1>
        <p class="mt-3">
            Layanan cleaning service instan untuk anak kost dan hunian kecil.<br>
            Pesan gampang, datang cepat, hasil bersih maksimal.
        </p>
        
        <a href="order.jsp" class="btn btn-yellow mt-4">
            Gas Bersihin! →
        </a>
    </div>
</section>

<!-- FEATURE -->
<section class="container my-5">
    <div class="row g-4">

        <div class="col-md-4">
            <div class="feature-card text-center">
                <h5>⏱ Tepat Waktu & Andal</h5>
                <p class="mt-3">
                    Cleaner datang sesuai jadwal dan kerja cepat tanpa ribet.
                    Kamu tinggal santai, kost langsung beres.
                </p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="feature-card text-center">
                <h5>🧹 Cleaner Terpercaya</h5>
                <p class="mt-3">
                    Tim cleaner terlatih dan terverifikasi.
                    Aman, sopan, dan hasil bersih maksimal.
                </p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="feature-card text-center">
                <h5>⭐ Kualitas Terbaik</h5>
                <p class="mt-3">
                    Standar kebersihan terjaga di setiap layanan.
                    Bersih rapi, kelihatan dan kerasa bedanya.
                </p>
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
