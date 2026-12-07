<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Order | Cleaning Kamar Mandi</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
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
    min-height: 100vh;
    background:
        linear-gradient(rgba(0,0,0,.55), rgba(0,0,0,.55)),
        url("assets/img/bg.png");
    background-size: cover;
    background-position: center;
    padding-top: 80px;
    color: white;
}

.order-card {
    background: #ffffff;
    border-radius: 28px;
    padding: 36px;
    margin-bottom: 80px;
    color: #000;
    box-shadow:
        0 20px 50px rgba(0,0,0,.25),
        0 10px 20px rgba(0,0,0,.15);
}

.form-select,
.form-control {
    border: 3px solid #0d6efd;
    border-radius: 18px;
    padding: 14px 18px;
    font-weight: 600;
    font-size: 17px;
}

.form-select:focus,
.form-control:focus {
    box-shadow: none;
    border-color: #0d6efd;
}


.radio-box {
    border: 3px solid #0d6efd;
    border-radius: 14px;
    padding: 16px;
}

.radio-item {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px;
    border-bottom: 2px solid #0d6efd;
}

.radio-item:last-child { border-bottom: none; }

.price {
    color: #0d6efd;
    font-weight: 700;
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

<h1 class="text-center fw-bold mb-5">Cleaning Kamar Mandi</h1>

<div class="row g-4 justify-content-center">

<!-- LEFT -->
<div class="col-md-6">
<div class="order-card">

<h5 class="fw-bold mb-2">Pilih Jenis Layanan</h5>
<select id="jenis" class="form-select form-select-lg mb-4">
    <option value="standard">Cleaning Standar</option>
    <option value="intensif">Cleaning Intensif</option>
</select>

<h5 class="fw-bold mb-2">Pilih Durasi Pengerjaan</h5>
<input type="number" id="durasi" value="1" min="1"
class="form-control form-control-lg">

</div>
</div>

<!-- RIGHT -->
<div class="col-md-5">
<form action="payment.jsp" method="post">
<div class="order-card">

<h5 class="fw-bold mb-4">Ringkasan Orderan</h5>

<p><strong>Layanan</strong><br>Cleaning Kamar Mandi</p>
<p><strong>Jenis Layanan</strong><br><span id="jenisText">Cleaning Standar</span></p>
<p><strong>Total Durasi</strong><br><span id="durasiText">1 jam</span></p>

<hr>

<p class="fw-bold">Total Harga</p>
<h4 class="price" id="totalHarga">Rp 65.000</h4>

<!-- 🔥 DATA YANG DIKIRIM -->
<input type="hidden" name="nama_layanan" value="Cleaning Kamar Mandi">
<input type="hidden" name="jenis_layanan" id="jenisHidden">
<input type="hidden" name="durasi" id="durasiHidden">
<input type="hidden" name="total_harga" id="totalHidden">

<button type="submit" class="btn btn-primary w-100 mt-3 py-2 fw-semibold">
    Lanjut Pembayaran
</button>

<p class="text-muted text-center mt-2" style="font-size:13px;">
    Perhatikan layanan yang dipilih sudah sesuai.
</p>

</div>
</form>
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
<script>
const harga = {
    standard: 65000,
    intensif: 70000
};

function updateHarga() {
    const jenis = document.getElementById("jenis").value;
    const durasi = document.getElementById("durasi").value;

    const total = harga[jenis] * durasi;

    document.getElementById("jenisText").innerText =
        jenis === "standard" ? "Cleaning Standar" : "Cleaning Intensif";

    document.getElementById("durasiText").innerText = durasi + " jam";

    document.getElementById("totalHarga").innerText =
        "Rp " + total.toLocaleString("id-ID");

    // 🔥 SYNC KE FORM (INI KUNCI)
    document.getElementById("jenisHidden").value = jenis;
    document.getElementById("durasiHidden").value = durasi;
    document.getElementById("totalHidden").value = total;
}

document.getElementById("jenis").addEventListener("change", updateHarga);
document.getElementById("durasi").addEventListener("input", updateHarga);

// INIT PERTAMA KALI
updateHarga();
</script>



</body>
</html>
